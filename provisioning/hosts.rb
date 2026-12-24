module HostsUtils
  # Lines "IP name" that vagrant-hostmanager has written in the hosts file of this
  # computer, one for each VM, whatever Vagrant project it belongs to.
  def self.vm_entries
    file = Vagrant::Util::Platform.windows? ? "#{ENV['WINDIR']}/System32/drivers/etc/hosts" : "/etc/hosts"
    return [] unless File.readable?(file)

    blocks = File.binread(file).scan(/^## vagrant-hostmanager-start.*?^## vagrant-hostmanager-end/m)
    blocks.flat_map(&:lines).map(&:split).select { |ip, name| ip =~ /\A\d+(\.\d+){3}\z/ && name }.map { |ip, name| "#{ip} #{name}" }
  end
end
