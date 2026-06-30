Vagrant.configure("2") do |config|
  config.vm.box = "debian/bookworm64"

  # Desativa a geração/substituição automática de chaves SSH
  config.ssh.insert_key = false

  if Vagrant.has_plugin?("vagrant-vbguest")
    config.vbguest.auto_update = false
  end

  config.vm.hostname = "julia.mayara"
  config.vm.network "public_network", bridge: "enp1s0"
  config.vm.network "private_network", ip: "192.168.56.189"

  config.vm.provider "virtualbox" do |vb|
    vb.memory = "1024"
    vb.gui = false
    vb.name = config.vm.hostname
    vb.check_guest_additions = false
  end

  # Provisionamento com Ansible
  config.vm.provision "ansible" do |ansible|
    ansible.playbook = "playbook_ansible.yml"
  end
end
