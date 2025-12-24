# ssh_setup.rb
# Helper function to configure SSH keys for a VM

def configure_ssh(vm, vm_name, ssh_key_path)
  id_file = ".vagrant/machines/#{vm_name}/vmware_desktop/id"

  if !File.exist?(id_file)
    # First boot: use insecure key
    vm.ssh.insert_key = true
    vm.ssh.private_key_path = ["~/.vagrant.d/insecure_private_key"]
  else
    # Subsequent boots: use custom key
    vm.ssh.insert_key = false
    vm.ssh.private_key_path = [
      "~/.vagrant.d/insecure_private_key",
      ".vagrant/machines/#{vm_name}/vmware_desktop/private_key",
      ssh_key_path
    ]
  end

  # Copy public key and set permissions
  vm.vm.provision "file",
    source: "#{ssh_key_path}.pub",
    destination: "/home/vagrant/.ssh/id_rsa.pub"

  vm.vm.provision "shell", inline: <<-SHELL
    mkdir -p /home/vagrant/.ssh
    grep -qxF "$(cat /home/vagrant/.ssh/id_rsa.pub)" /home/vagrant/.ssh/authorized_keys || \
      cat /home/vagrant/.ssh/id_rsa.pub >> /home/vagrant/.ssh/authorized_keys
    chown -R vagrant:vagrant /home/vagrant/.ssh
    chmod 700 /home/vagrant/.ssh
    chmod 600 /home/vagrant/.ssh/authorized_keys
  SHELL
end