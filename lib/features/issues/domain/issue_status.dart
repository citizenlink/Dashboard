enum IssueStatus {
  submitted,
  assigned,
  inProgress,
  resolved,
  closed,
}

extension IssueStatusX on IssueStatus {
  String get dbValue => switch (this) {
        IssueStatus.submitted => 'submitted',
        IssueStatus.assigned => 'assigned',
        IssueStatus.inProgress => 'in_progress',
        IssueStatus.resolved => 'resolved',
        IssueStatus.closed => 'closed',
      };
}

class IssueLifecycle {
  const IssueLifecycle._();

  static const Map<IssueStatus, Set<IssueStatus>> transitions = {
    IssueStatus.submitted: {IssueStatus.assigned},
    IssueStatus.assigned: {IssueStatus.inProgress},
    IssueStatus.inProgress: {IssueStatus.resolved},
    IssueStatus.resolved: {IssueStatus.inProgress, IssueStatus.closed},
    IssueStatus.closed: {},
  };

  static bool canTransition(IssueStatus from, IssueStatus to) {
    return transitions[from]?.contains(to) ?? false;
  }
}
