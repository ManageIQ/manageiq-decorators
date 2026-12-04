class ManageIQ::Providers::HpcManagerDecorator < MiqDecorator
  def self.fonticon
    'pficon pficon-server'
  end

  def fonticon
    nil
  end

  def fileicon
    "svg/vendor-#{image_name}.svg"
  end

  def quadicon
    icon = {
      :top_left     => {
        :text    => t = hpc_nodes.size,
        :tooltip => n_("%{number} Node", "%{number} Nodes", t) % {:number => t}
      },
      :top_right    => {
        :text    => t = hpc_queues.size,
        :tooltip => n_("%{number} Queue", "%{number} Queues", t) % {:number => t}
      },
      :bottom_left  => {
        :fileicon => fileicon,
        :tooltip  => ui_lookup(:model => type)
      },
      :bottom_right => QuadiconHelper.provider_status(authentication_status, enabled?)
    }
    icon[:middle] = QuadiconHelper::POLICY_SHIELD if get_policies.present?
    icon
  end
end
