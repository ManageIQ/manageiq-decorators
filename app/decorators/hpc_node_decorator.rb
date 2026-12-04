class HpcNodeDecorator < MiqDecorator
  def self.fonticon
    'pficon pficon-server'
  end

  def quadicon
    {:fonticon => fonticon}
  end
end
