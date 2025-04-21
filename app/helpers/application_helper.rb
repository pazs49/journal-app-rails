module ApplicationHelper
  def render_turbo_stream_flash_messages
    turbo_stream.prepend "flash", partial: "shared/flash"
  end

  def flash_classes(type)
    {
      notice: 'bg-green-200 text-green-800',
      alert: 'bg-red-200 text-red-800'
    }[type.to_sym] || 'bg-red-200 text-red-800'
  end
end
