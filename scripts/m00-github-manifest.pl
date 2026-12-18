#!/usr/bin/env perl
use v5.36;
use utf8;
use FindBin qw($RealBin);
use JSON::PP qw(decode_json);

sub read_source ($path, $encoding) {
    open my $file, "<:$encoding", "$RealBin/../$path" or die "$path: $!\n";
    local $/;
    return <$file>;
}

sub markdown_table ($text, $section, $next_heading) {
    my ($table) = $text =~ /^\Q$section\E\n(.*?)(?=^\Q$next_heading\E)/ms;
    die "Roadmap section missing: $section\n" unless defined $table;
    return map { [split / \| /, substr($_, 2, -2)] }
        grep { /^\| (?:M0[0-8]|EP-00\.)/ } split /\n/, $table;
}

sub roadmap_issue ($id, $kind, $milestone, $title, $body, $parent = undef) {
    return {
        id => $id,
        kind => $kind,
        milestone => $milestone,
        title => "[$id] $title",
        body => $body,
        parent => $parent,
        dependencies => [],
        status => 'Backlog',
    };
}

sub add_epic_and_feature (
    $issues, $milestone, $epic_id, $epic_title, $feature_id, $goal, $source,
) {
    push @$issues,
        roadmap_issue(
            $epic_id, 'epic', $milestone, $epic_title,
            "**Milestone.** $milestone\n\n**Capacidade.** $goal\n\n$source\n",
        ),
        roadmap_issue(
            $feature_id, 'feature', $milestone, $goal,
            "**Milestone.** $milestone · **Épico.** $epic_id\n\n**Capacidade.** $goal\n\n$source\n",
            $epic_id,
        );
}

sub task_body ($task, $epic_id, $role, $link_root) {
    my $id = $task->{id};
    my $slug = lc "$id--$task->{feature}";
    $slug =~ s/\.//g;
    my $backlog = "$link_root/docs/engineering/M00-BACKLOG.md#$slug";
    my $source = "[Backlog consolidado]($backlog)";
    if ($id eq 'M00-T01') {
        $source .= " · [Especificação]($link_root/specs/m00-t01.md)"
            . " · [PR #3](https://github.com/jhow-043/pour-soi/pull/3)"
            . " · [Revisão independente](https://github.com/jhow-043/pour-soi/pull/3"
            . "#pullrequestreview-6302648996)";
    } elsif ($id eq 'M00-T02') {
        $source .= " · [Especificação]($link_root/specs/m00-t02.md)"
            . " · [PR #4](https://github.com/jhow-043/pour-soi/pull/4)"
            . " · [Parecer final](https://github.com/jhow-043/pour-soi/pull/4"
            . "#issuecomment-7634101153)";
    } elsif ($id eq 'M00-T03') {
        $source .= " · [ADR-007]($link_root/docs/adr/007-entrega-e-implantacao.md)"
            . " · [RT-09]($link_root/docs/engineering/BASELINE.md#2-consolidações-aprovadas)";
    } elsif ($id eq 'M00-T04') {
        $source .= " · [Registro de homologação]($link_root/specs/m00-t04.md"
            . "#registro-de-homologação)"
            . " · [PR #81](https://github.com/jhow-043/pour-soi/pull/81)";
    }

    my $supplements = join '', map { "- $_\n" } $task->{supplements}->@*;
    my $context =
        "## Identificação e contexto\n\n"
        . "**Milestone.** M00 · **Épico.** $epic_id · **Feature.** $task->{feature}\n\n"
        . "$source\n\n"
        . "**Classe e especialização.** $task->{classification}, $role\n\n"
        . "## Dependências e escopo\n\n"
        . "<!-- m00-dependencies:start -->\n<!-- m00-dependencies:end -->\n"
        . "\n$supplements\n"
        . "## Critérios de aceitação\n\n$task->{acceptance}\n";
    my $evidence = $task->{status} eq 'completed'
        ? "Consultar a especificação, a revisão independente e a integração acima."
        : "Detalhar escopo, testes, evidências e revisor na especificação antes de Ready.";
    return "$context\n## Testes, evidências e prontidão\n\n$evidence\n";
}

my $acv_path = 'docs/engineering/ACV-006_Planejamento_do_Desenvolvimento_v1.0.md';
my $dag_path = 'docs/engineering/M00-DAG.json';
my $root = 'https://github.com/jhow-043/pour-soi/blob/main';
my $acv = read_source($acv_path, 'encoding(UTF-8)');
my $dag = decode_json(read_source($dag_path, 'raw'));
my @milestones = map {
    my ($id, $title, $description) = @$_;
    +{ id => $id, title => "$id · $title", description => $description };
} markdown_table($acv, '### 3.1 / Q08 | Roadmap aprovado', '### 3.2');

my (@issues, %epic_by_feature);
for my $row (markdown_table($acv, '## Anexo A | Backlog operacional do M00', '### Convenções')) {
    my ($epic, $feature, $goal) = @$row;
    my ($epic_id, $epic_title) = split / /, $epic, 2;
    $epic_by_feature{$feature} = $epic_id;
    my $source = "[ACV-006, Anexo A]($root/$acv_path#anexo-a--backlog-operacional-do-m00)";
    add_epic_and_feature(\@issues, 'M00', $epic_id, $epic_title, $feature, $goal, $source);
}

for my $row (markdown_table($acv, '## Anexo B | Épicos, features e rastreabilidade inicial',
        '### Anexo B')) {
    my ($epic, $feature, $requirements) = @$row;
    my ($milestone, $epic_id, $epic_title) = $epic =~ /^(M0[1-8]) \/ (EP-\S+) (.+)$/;
    my ($feature_id, $goal) = split / /, $feature, 2;
    my $anchor = 'anexo-b--épicos-features-e-rastreabilidade-inicial';
    my $source = "[ACV-006, Anexo B]($root/$acv_path#$anchor)"
        . " · **RF previstos.** $requirements";
    add_epic_and_feature(\@issues, $milestone, $epic_id, $epic_title, $feature_id, $goal, $source);
}

my %task_ids = map { $_->{id} => 1 } $dag->{tasks}->@*;
my %rank;
for my $id ($dag->{topological_order}->@*) {
    die "Invalid topological ID: $id\n" if !$task_ids{$id} || exists $rank{$id};
    $rank{$id} = scalar keys %rank;
}

my $edges = 0;
for my $task ($dag->{tasks}->@*) {
    my $id = $task->{id};
    die "Invalid task ID: $id\n" unless $id =~ /^M00-T(?:0[1-9]|1[0-9]|2[0-7])$/;
    my %seen;
    for my $dep ($task->{dependencies}->@*) {
        die "Invalid dependency: $id -> $dep\n"
            if !exists $rank{$dep} || $rank{$dep} >= $rank{$id} || $seen{$dep}++;
        $edges++;
    }
    my ($title, $role) = $task->{task} =~ /^(.+)\. ([^.]+)\.$/;
    my ($priority, $complexity, $risk) = $task->{classification} =~ /^(P[0-3]) (C[1-4])\/(R[1-4])$/;
    my $feature = $task->{feature};
    die "Invalid task metadata: $id\n"
        unless $title && $priority && exists $epic_by_feature{$feature};
    my $issue = roadmap_issue(
        $id, 'task', 'M00', $title, task_body($task, $epic_by_feature{$feature}, $role, $root),
        $feature,
    );
    $issue->{dependencies} = $task->{dependencies};
    if ($task->{status} eq 'completed') {
        $issue->{status} = 'Done';
    } elsif ($id eq 'M00-T03' && $task->{status} eq 'in_review') {
        $issue->{status} = 'In Progress';
    }
    @$issue{qw(priority complexity risk specialization)} = ($priority, $complexity, $risk, $role);
    push @issues, $issue;
}

my %by_id = map { $_->{id} => $_ } @issues;
my %by_milestone = map { $_->{id} => 1 } @milestones;
die "Unexpected issue or dependency count\n"
    unless @milestones == 9 && keys(%by_milestone) == 9 && @issues == 75 && keys(%by_id) == 75
    && $dag->{tasks}->@* == 27 && keys(%task_ids) == 27 && keys(%rank) == 27 && $edges == 63;
die "Unknown or inconsistent milestone or parent\n"
    if grep {
        !$by_milestone{$_->{milestone}}
            || (defined $_->{parent} && (!$by_id{$_->{parent}}
                || $by_id{$_->{parent}}->{milestone} ne $_->{milestone}))
    } @issues;

print JSON::PP->new->utf8->canonical->pretty->encode({
    repository => 'jhow-043/pour-soi',
    labels => [
        { name => 'type:epic', color => '5319e7', description => 'Épico do roadmap' },
        { name => 'type:feature', color => '1d76db', description => 'Feature do roadmap' },
        { name => 'type:task', color => '0e8a16', description => 'Tarefa de engenharia' },
        { name => 'technical-debt', color => 'd93f0b', description => 'Dívida técnica' },
    ],
    milestones => \@milestones,
    issues => \@issues,
});
