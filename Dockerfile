FROM python:3.15.0a5-alpine3.23

# docker build -f Dockerfile -t internsohaib/docker-practice-app:v1 .
# docker push internsohaib/docker-practice-app:v1
# docker run -it -p 3000:8000 docker-practice-app:v1
# 1 WORKDIR /app 


#  run command go to the app folder we select where we gonna run these things 
#RUN echo "hello" > index.html {not a good idea}to run code 
# COPY local_folder container_folder
RUN mkdir -p /static_folder
COPY ./static_html  /static_folder
# what we can also do is un comment 1 and place . in place of  /static_folder 
#it will copy code inside app folder

CMD [ "python","-m","http.server","8000" ]