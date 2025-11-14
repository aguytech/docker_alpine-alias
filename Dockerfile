FROM alpine:latest
WORKDIR /·
COPY ./.rc /root/
COPY ./90_aliases.sh /etc/profile.d/
#COPY ./90_alpine.sh /etc/profile.d/
RUN mv /etc/profile.d/20locale.sh /etc/profile.d/20_locale.sh
RUN mv /etc/profile.d/color_prompt.sh.disabled /etc/profile.d/20_color_prompt.sh
RUN apk update && apk upgrade
# RUN [ "/bin/sh", "-c", "mv /etc/profile.d/color_prompt.sh.disabled /etc/profile.d/color_prompt.sh" ]
ENV ENV="/root/.rc"
ENTRYPOINT ["/bin/sh"]
# EXPOSE 80
# VOLUME /data
# Définition d'une étiquette arbitraire sur notre image
LABEL description="alpine:latest with minimal aliases in sh"
