class HpcNodeDecorator < MiqDecorator
  def self.fonticon
    'fa fa-tasks'
  end

  def quadicon
    {:fonticon => fonticon}
  end
end
