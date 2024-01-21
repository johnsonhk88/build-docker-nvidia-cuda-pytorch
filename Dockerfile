# https://hub.docker.com/r/nvidia/cuda base image
# FROM nvidia/cuda:11.4.2-cudnn8-devel-ubuntu20.04
FROM nvidia/cuda:12.2.0-devel-ubuntu22.04 

ARG DEBIAN_FRONTEND=noninteractive

# Set bash as default shell
ENV SHELL=/bin/bash

USER root

# Set working directory
WORKDIR /home/apps/

#RUN echo "Install Apt package"
#Build with install some library
RUN apt-get update && apt-get install -y \
    apt-utils \
    vim \
    python3-pip \
    python3-tk \
    nano \
    git \
    v4l-utils \
    ffmpeg \
    graphviz


COPY requirements.txt ./requirements.txt

# alias python='python3'
RUN ln -s /usr/bin/python3 /usr/bin/python

#RUN echo "Install pip package"
#https://pytorch.org/
# install pytorch 1.11  for cuda11.3 
# RUN pip3 install \
#     torch==1.11.0+cu113 \
#     torchvision==0.12.0+cu113 \
#     torchaudio==0.11.0+cu113 -f https://download.pytorch.org/whl/cu113/torch_stable.html
#instll pytorch 2.0.1 for cuda11.8 stable version 

RUN pip3 install \
    torch torchvision \
    torchaudio --index-url https://download.pytorch.org/whl/cu118

#install tensorflow  gpu version
RUN python3 -m pip install tensorflow[and-cuda]

#install pip package 
RUN pip3 install -r requirements.txt

# RUN pip3 install \
#     numpy \
#     jupyterlab \
#     scikit-learn \
#     numpy-financial \
#     nltk \
#     matplotlib \
#     pandas \
#     joblib \
#     pandas-profiling \
#     opencv-python \
#     imutils \
#     scikit-image




CMD ["jupyter", "lab", "--ip=0.0.0.0", "--port=9898", "--allow-root", "--no-browser"]
EXPOSE 9898