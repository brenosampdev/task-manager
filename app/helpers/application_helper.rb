module ApplicationHelper
  def error_alert(object)
    render "shared/error_alert", object: object if object.errors.any?
  end

  def success_notice(notice, extra_text = nil)
    render "shared/success_notice", notice: notice, extra_text: extra_text if notice.present?
  end

  def format_due_date(date)
    date.strftime("%d/%m/%Y")
  end
end
