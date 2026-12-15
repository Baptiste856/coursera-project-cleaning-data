library(dplyr)
datate <- read.table("./UCI HAR Dataset/test/X_test.txt")
datatr <- read.table("./UCI HAR Dataset/train/X_train.txt")
subjectte <- read.table("./UCI HAR Dataset/test/subject_test.txt")
subjecttr <- read.table("./UCI HAR Dataset/train/subject_train.txt")
activitete <- read.table("./UCI HAR Dataset/test/y_test.txt")
activitetr <- read.table("./UCI HAR Dataset/train/y_train.txt")
features <- read.table("./UCI HAR Dataset/features.txt")
data <- bind_rows(datate,datatr)
names(data) <- features[[2]]
subject <- bind_rows(subjectte,subjecttr)
names(subject) <- c("Subject")
activity <- bind_rows(activitete,activitetr)
names(activity) <- c("Activity")
dataset <- bind_cols(data,subject,activity)
rm(datate,datatr,subjectte,subjecttr,activitete,activitetr,data,subject,activity,features)
vec <- c("WALKING","WALKING_UPSTAIRS","WALKING_DOWNSTAIRS","SITTING","STANDING","LAYING")
for(i in 0:length(dataset[,"Activity"])){
  dataset[,"Activity"][i] <- vec[as.numeric(dataset[,"Activity"][i])]
}
vec <- c()
for(i in 0:length(names(dataset))){
  if(length(grep("([Mm]ean)|[Ss]td",names(dataset)[i]))>0){
    vec <- append(vec,i)
  }
}
dataset1 <- select(dataset,all_of(vec),"Subject","Activity")
dataset2 <- group_by(dataset1,Subject,Activity)
dataset2 <- summarise(dataset2,across(1:86,mean))