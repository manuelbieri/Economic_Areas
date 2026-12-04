# Loop over all directories to create archives of sets
for i in 'Berlin' 'Deutschland' 'Polen' 'Rhine' 'BeNeDeu';
do
  zip ./Sets/$i.zip ./Images/Indicators/$i/*
  echo $i
done

for i in 'Logistics' 'Economy';
do
  zip ./Sets/$i.zip ./Images/Infrastructure/$i/*
  echo $i
done
