#!/bin/bash

# Install Just, the command runner.
if hash just &>/dev/null; then
    echo "just is already installed"
else
    cd $(mktemp -d)
    trap 'exit' ERR
    echo "Installing just"
    wget -q "https://github.com/casey/just/releases/download/v0.8.3/just-v0.8.3-x86_64-unknown-linux-musl.tar.gz"
    tar -xf "just-v0.8.3-x86_64-unknown-linux-musl.tar.gz"
    cp just /usr/local/bin
    cd -
fi

# Use a different ‘target’ directory on the VM than on the host.
# By default it just uses the one in /vagrant/target, which can
# cause problems if it has different permissions than the other
# directories, or contains object files compiled for the host.
echo 'PATH="/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin:/home/$testuser/.cargo/bin"' > /etc/environment
echo 'CARGO_TARGET_DIR="/home/$testuser/target"'                                                     >> /etc/environment


# Create a variety of misc scripts.

ln -sf /vagrant/devtools/dev-run-debug.sh   /usr/bin/exa
ln -sf /vagrant/devtools/dev-run-release.sh /usr/bin/rexa

echo -e "#!/bin/sh\ncargo build --manifest-path /vagrant/Cargo.toml \\$@" > /usr/bin/build-exa
ln -sf /usr/bin/build-exa /usr/bin/b

echo -e "#!/bin/sh\ncargo test --manifest-path /vagrant/Cargo.toml \\$@ -- --quiet" > /usr/bin/test-exa
ln -sf /usr/bin/test-exa /usr/bin/t

echo -e "#!/bin/sh\n/vagrant/xtests/run.sh" > /usr/bin/run-xtests
ln -sf /usr/bin/run-xtests /usr/bin/x

echo -e "#!/bin/sh\nbuild-exa && test-exa && run-xtests" > /usr/bin/compile-exa
ln -sf /usr/bin/compile-exa /usr/bin/c

echo -e "#!/bin/sh\nbash /vagrant/devtools/dev-package-for-linux.sh \\$@" > /usr/bin/package-exa
echo -e "#!/bin/sh\ncat /etc/motd" > /usr/bin/halp

chmod +x /usr/bin/{exa,rexa,b,t,x,c,build-exa,test-exa,run-xtests,compile-exa,package-exa,halp}


# Configure the welcoming text that gets shown:

# Capture the help text so it gets displayed first
rm -f /etc/update-motd.d/*
bash /vagrant/devtools/dev-help.sh > /etc/motd

# Tell bash to execute a bunch of stuff when a session starts
echo "source /vagrant/devtools/dev-bash.sh" > /home/$testuser/.bash_profile
chown $testuser /home/$testuser/.bash_profile

# Link the completion files so they’re “installed”:

# bash
test -h /etc/bash_completion.d/exa \
|| ln -s /vagrant/contrib/completions.bash /etc/bash_completion.d/exa

# zsh
test -h /usr/share/zsh/vendor-completions/_exa \
|| ln -s /vagrant/contrib/completions.zsh /usr/share/zsh/vendor-completions/_exa

# fish
test -h /usr/share/fish/completions/exa.fish \
|| ln -s /vagrant/contrib/completions.fish /usr/share/fish/completions/exa.fish

# TODO
# config.vm.provision :shell, privileged: true,  path: 'devtools/dev-set-up-environment.sh'
# config.vm.provision :shell, privileged: false, path: 'devtools/dev-create-test-filesystem.sh'