# ssh_setup.rb
# Configures SSH keys for a Vagrant VM

def configure_ssh(vm, vm_name, ssh_key_path)
  # Detect if it's the first or a subsequent boots
  id_file = ".vagrant/machines/#{vm_name}/vmware_desktop/id"

  if !File.exist?(id_file)
    # First boot is allowed to use insecure key
    vm.ssh.insert_key = true
  else
    # Subsequent boots uses custom key
    # Disable Vagrant's default insecure key insertion
    vm.ssh.insert_key = false
    # Paths to the private key
    vm.ssh.private_key_path = File.expand_path(ssh_key_path)
  end

  # Copy custom public SSH key to VM
  vm.vm.provision "file",
    source: "#{ssh_key_path}.pub",
    destination: "/home/vagrant/.ssh/custom_vagrant_key.pub"

  # Set permissions/ownership
  vm.vm.provision "shell", inline: <<-SHELL
    mkdir -p /home/vagrant/.ssh
    grep -qxF "$(cat /home/vagrant/.ssh/custom_vagrant_key.pub)" \
      /home/vagrant/.ssh/authorized_keys || \
      cat /home/vagrant/.ssh/custom_vagrant_key.pub >> /home/vagrant/.ssh/authorized_keys
    chown -R vagrant:vagrant /home/vagrant/.ssh
    chmod 700 /home/vagrant/.ssh
    chmod 600 /home/vagrant/.ssh/authorized_keys
  SHELL
end