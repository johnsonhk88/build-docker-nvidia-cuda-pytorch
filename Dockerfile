# https://hub.docker.com/r/nvidia/cuda base image
FROM nvidia/cuda:11.4.2-cudnn8-devel-ubuntu20.04

# Set bash as default shell
ENV SHELL=/bin/bash

# Set working directory
WORKDIR /home/apps/

#RUN echo "Install Apt package"
#Build with install some library
RUN apt-get update && apt-get install -y \
    apt-utils \
    vim \
    python3-pip \
    nano \
    git \
    v4l-utils


# alias python='python3'
RUN ln -s /usr/bin/python3 /usr/bin/python

#RUN echo "Install pip package"

RUN pip3 install \
    numpy \
    jupyterlab \
    scikit-learn \
    numpy-financial \
    nltk \
    matplotlib \
    pandas \
    joblib \
    pandas-profiling \
    opencv-python \
    imutils \
    scikit-image

# install pytorch 1.11  for cuda11.3 
RUN pip3 install \
    torch==1.11.0+cu113 \
    torchvision==0.12.0+cu113 \
    torchaudio==0.11.0+cu113 -f https://download.pytorch.org/whl/cu113/torch_stable.html


CMD ["jupyter", "lab", "--ip=0.0.0.0", "--port=9898", "--allow-root", "--no-browser"]
EXPOSE 9898