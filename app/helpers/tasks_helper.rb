module TasksHelper
  def priority_badge_class(task)
    case task.priority
    when "low"      then "badge-ghost"
    when "medium"   then "badge-info"
    when "high"     then "badge-warning"
    when "highest"  then "badge-error"
    end
  end

  def completed_task_classes(task)
    "line-through text-white/40" if task.completed?
  end

  def status_badge_class(task)
    task.completed? ? "badge-success" : "badge-ghost"
  end

  def due_date_badge_class(task)
    if !task.completed? && task.due_date < Date.today
      "badge-error"
    else
      "badge-info"
    end
  end

  def priority_badge(task)
    content_tag(:span, task.priority.humanize, class: "badge #{priority_badge_class(task)} badge-sm")
  end

  def status_badge(task)
    content_tag(:span, task.status.humanize, class: "badge #{status_badge_class(task)} badge-sm")
  end

  def due_date_badge(task)
    return unless task.due_date.present?
    content_tag(:span, class: "badge #{due_date_badge_class(task)} badge-sm") do
      icon("calendar", css_class: "size-3 mr-1") + format_due_date(task.due_date)
    end
  end
end
