FROM jpangia/ubuntu-rust:1.90

# create vagrant user 
RUN useradd --create-home --shell=/bin/bash --groups=sudo vagrant
# USER vagrant

# set time zone to utc
ENV TZ=UTC
ENV testuser=vagrant

# RUN mkdir /$testuser

# install dependencies
RUN ["apt", "update"]
RUN ["apt", "install", "-y", "git", "gcc", "curl", "wget", "systemd", "attr", "libgit2-dev", "zip", "fish", "zsh", "bash", "bash-completion"]

# install testing tool
RUN ["cargo", "install", "-q", "--git", "https://github.com/ogham/specsheet"]

# RUN /bin/bash /$testuser/vagrant-like-setup.sh