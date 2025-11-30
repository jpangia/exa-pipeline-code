FROM rust:1.90

RUN ["apt", "update"]
RUN ["apt", "install", "-y", "pandoc"]

RUN ["rustup", "default", "1.90"]
RUN ["rustup", "component", "add", "--toolchain", "1.90.0-x86_64-unknown-linux-gnu", "rustfmt"]
RUN ["rustup", "component", "add", "--toolchain", "1.90.0-x86_64-unknown-linux-gnu", "clippy"]
RUN ["cargo", "install", "cargo-deb"]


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