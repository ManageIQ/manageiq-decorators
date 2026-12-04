class HpcNodeDecorator < MiqDecorator
  def self.fonticon
    'fa fa-list-ol'
  end

  def quadicon
    {:fonticon => fonticon}
  end
end
