FROM ubuntu:latest
RUN mkdir /install
WORKDIR /install
RUN apt update
RUN apt -y install apache2
RUN apt -y install python3 python3-pip
COPY requirements.txt requirements.txt
RUN pip install -r /install/requirements.txt --break-system-packages
COPY --chmod=777 app_script.sh /install/app_script.sh
COPY --chmod=777 main.sh /install/main.sh
CMD ["/install/main.sh"]