# Loop over all directories to create archives of sets
for i in 'Berlin' 'Deutschland' 'Polen' 'Rhine' 'BeNeDeu';
do
  zip ./Sets/$i.zip ./Images/Indicators/$i/*
  echo $i
done