FROM archlinux:latest

# set time zone to utc
ENV TZ=UTC
ENV testuser=vagrant

# create vagrant user 
RUN useradd --create-home --shell=/bin/bash --groups=adm,wheel ${testuser}
RUN passwd -d ${testuser}

# allow wheel to run passwordless sudo
RUN mkdir -p /etc/sudoers.d/
RUN echo '%wheel ALL=(ALL) NOPASSWD: ALL' > /etc/sudoers.d/wheel_nopasswd

COPY --chmod=644 --chown=root:root pacman.conf /etc/pacman.conf

# change umask for root
RUN echo 'umask 002' >> /root/.bashrc

# install dependencies
RUN ["pacman", "-Sy", "--noconfirm", "base-devel"]

# install dependencies
RUN ["pacman", "-Sy", "--noconfirm", "sudo", "git", "gcc", "glibc", "curl", "wget", "attr", "libgit2", "zip", "fish", "zsh", "bash", "bash-completion"]


### as vagrant user ###
USER vagrant

# change umask for vagrant
RUN echo 'umask 002' >> /home/vagrant/.bashrc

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
# TODO: we had to sudo the cp; this might cause problems
RUN <<EOF
cd $(mktemp -d)
    trap 'exit' ERR
    echo "Installing just"
    wget -q "https://github.com/casey/just/releases/download/v0.8.3/just-v0.8.3-x86_64-unknown-linux-musl.tar.gz"
    tar -xf "just-v0.8.3-x86_64-unknown-linux-musl.tar.gz"
    sudo cp just /usr/local/bin
    cd -
EOF

# return to being root
USER root
