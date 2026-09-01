set -e
sudo apt-get -y update
sudo apt-get -y install \
	ninja-build \
	gettext \
	cmake \
	curl \
	build-essential \
	git \
	clang \
	file
curl https://sh.rustup.rs -sSf | sh -s -- -y
