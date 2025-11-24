#!/bin/bash
#
read -p "enter num1: " num1
read -p "enter num2: " num2

sum=$((num1 + num2))
diff=$((num1 - num2))

echo "num1 + num2 = $sum"

echo "THe diff between num1 and num2 is $diff"

prod=$((num1 * num2))
echo "num * num2 is $prod"

div=$((num1 / num2))
echo "num1 / num2 is $div"


