FROM ubuntu:24.04
LABEL maintainer="Thomas Kent <docker@teeks99.com>"

RUN echo staring build \
 # Remove the default 'ubuntu' non-root user, we will create our own at runtime
 && touch /var/mail/ubuntu \
 && chown ubuntu /var/mail/ubuntu \
 && userdel -r ubuntu \
 # Basic prereqs
 && apt-get update \
 && apt-get install -y \
  software-properties-common \
  gnupg \
# Needed for repo access
  apt-transport-https \
  ca-certificates 

# Install pre-reqs
RUN apt-get update \
 && apt-get install -y \
  ca-certificates \
  build-essential \
  git \
  wget \
  python3 \
  python3-dev \
  python3-numpy \
  libjpeg-dev \
  libpng-dev \
  libssl-dev \
  libtiff-dev \
  libbz2-dev \
  liblzma-dev \
  libicu-dev \
  libopenmpi-dev \
  zlib1g-dev \
  # Python 2.7 Dependencies
  gdb \
  lcov \
  pkg-config \
  libffi-dev \
  libgdbm-dev \
  libgdbm-compat-dev \
  libncurses5-dev \
  libreadline6-dev \
  libsqlite3-dev \
  lzma \
  lzma-dev \
  tk-dev \
  uuid-dev \
# Python 2.7
 && cd /tmp \
 && wget https://www.python.org/ftp/python/2.7.18/Python-2.7.18.tgz \
 && tar -xf Python-2.7.18.tgz \
 && cd Python-2.7.18 \
 && ./configure --enable-shared \
 && make -j`nproc` \
 && make install \
 && ldconfig


## Use this
#FROM teeks99/python2:ubuntu24.04 AS pysrc
## Copy in the build of python 2.7
#COPY --from=pysrc /usr/local/include/python2.7/ /usr/local/include/python2.7/
#COPY --from=pysrc /usr/local/lib/python2.7/ /usr/local/lib/python2.7/
#COPY --from=pysrc /usr/local/lib/libpython2.7.so /usr/local/lib/libpython2.7.so.1.0 /usr/local/lib/
#COPY --from=pysrc /usr/local/lib/pkgconfig/python-2.7.pc /usr/local/lib/pkgconfig/python.pc /usr/local/lib/pkgconfig/python2.pc /usr/local/lib/pkgconfig/
#COPY --from=pysrc /usr/local/bin/python2 /usr/local/bin/python2-config /usr/local/bin/python2.7 /usr/local/bin/smtpd.py /usr/local/bin/python2.7-config /usr/local/bin/2to3 /usr/local/bin/idle /usr/local/bin/pydoc /usr/local/bin/python /usr/local/bin/python-config /usr/local/bin/
#RUN ldconfig