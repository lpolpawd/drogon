FROM ubuntu:22.04

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && apt-get install -y \
    git gcc g++ cmake libjsoncpp-dev uuid-dev \
    zlib1g-dev openssl libssl-dev \
    && rm -rf /var/lib/apt/lists/*

# Build & install Drogon
RUN git clone --depth 1 --recurse-submodules \
      https://github.com/drogonframework/drogon /tmp/drogon \
    && cd /tmp/drogon && mkdir build && cd build \
    && cmake .. -DCMAKE_BUILD_TYPE=Release \
    && make -j2 && make install && ldconfig \
    && rm -rf /tmp/drogon

# Build aplikasimu
WORKDIR /app
COPY . .
RUN mkdir -p build && cd build \
    && cmake .. -DCMAKE_BUILD_TYPE=Release \
    && make -j2

EXPOSE 10000
CMD ["./build/myapp"]