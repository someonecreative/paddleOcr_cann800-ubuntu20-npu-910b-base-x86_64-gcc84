FROM ccr-2vdh3abv-pub.cnc.bj.baidubce.com/device/paddle-npu:cann800-ubuntu20-npu-910b-base-x86_64-gcc84
WORKDIR /app
RUN apt-get update && \
    apt-get install -y --no-install-recommends git supervisor && \
    rm -rf /var/lib/apt/lists/*

RUN pip install paddlepaddle=3.2.0 -i https://www.paddlepaddle.org.cn/packages/nightly/cpu/
RUN pip install paddle-custom-npu=3.2.0 -i https://www.paddlepaddle.org.cn/packages/nightly/npu/
RUN pip install "paddleocr[all]"
RUN pip install paddlex[serving]

RUN mkdir -p /var/log

COPY supervisord.conf /etc/supervisord.conf
COPY start_services.sh /app/start_services.sh
RUN chmod +x /app/start_services.sh

EXPOSE 8080 8081
CMD ["/app/start_services.sh"]
