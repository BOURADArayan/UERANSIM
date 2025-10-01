FROM ubuntu:22.04

# Installer dépendances
RUN apt-get update && apt-get install -y \
    git \
    build-essential \
    cmake \
    libsctp-dev \
    iproute2 \
    iputils-ping \
    net-tools \
    && rm -rf /var/lib/apt/lists/*

# Copier le code source
WORKDIR /UERANSIM
COPY . .

# Compiler UERANSIM
RUN mkdir -p build && \
    cd build && \
    cmake -DCMAKE_BUILD_TYPE=Release .. && \
    make -j$(nproc)

# Ajouter UERANSIM dans le PATH
ENV PATH="/UERANSIM/build:${PATH}"

# Interface par défaut
CMD ["bash"]
