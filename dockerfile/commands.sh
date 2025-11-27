#!/bin/sh

docker build . -t clementulrich/python_helloworld

docker run clementulrich/python_helloworld

docker push clementulrich/python_helloworld

