FROM ubuntu:latest

# set time zone to utc
ENV TZ=UTC
ENV testuser=vagrant

# create vagrant user 
RUN useradd --create-home --shell=/bin/bash --groups=adm,cdrom,sudo,dip,plugdev ${testuser}
RUN passwd -d ${testuser}

# install dependencies
RUN ["apt", "update"]
RUN ["apt", "install", "-y", "build-essential", "curl"]

# install dependencies
RUN ["apt", "install", "-y", "sudo", "locales", "git", "gcc", "curl", "wget", "systemd", "attr", "libgit2-dev", "zip", "fish", "zsh", "bash", "bash-completion"]


### as vagrant user from now on ###
USER vagrant

# install rustup
RUN curl https://sh.rustup.rs -sSf | sh -s -- -y --target=1.90

# set path
ENV PATH="/home/${testuser}/.cargo/bin:${PATH}"

# install correct toolchain
RUN ["rustup", "default", "1.90"]

# install cargo-hack
RUN ["cargo", "install", "cargo-hack@0.5.27"]

# install testing tool
RUN ["cargo", "install", "-q", "--git", "https://github.com/ogham/specsheet"]

# install Just, the command runner
RUN <<EOF
cd $(mktemp -d)
    trap 'exit' ERR
    echo "Installing just"
    wget -q "https://github.com/casey/just/releases/download/v0.8.3/just-v0.8.3-x86_64-unknown-linux-musl.tar.gz"
    tar -xf "just-v0.8.3-x86_64-unknown-linux-musl.tar.gz"
    cp just /usr/local/bin
    cd -
EOF

USER root

# RUN /bin/bash /$testuser/vagrant-like-setup.sh