FROM debian:latest

# install dependencies
RUN ["apt", "update"]
RUN ["apt", "install", "-y", "build-essential", "curl"]

# install rustup
RUN curl https://sh.rustup.rs -sSf | sh -s -- -y --target=1.90

# set path
ENV PATH="/root/.cargo/bin:${PATH}"

# install correct toolchain
RUN ["rustup", "default", "1.90"]

# install cargo-hack
RUN ["cargo", "install", "cargo-hack@0.5.27"]