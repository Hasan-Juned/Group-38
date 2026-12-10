# read the csv file first
cars <- read.csv("Cars_Datasets_2025.csv")

# Independent variable is: Horse Power
# Dependent variable is: Total Speed

# in this dataset first we need to clean data specially for our selected variables' column

# Rename Total.Speed to Maximum.Speed
names(cars)[names(cars) == "Total.Speed"] <- "Maximum.Speed"

# Horse Power column has character data like: 963 hp, so firstly removed " hp" to make 963 as numerical
cars$HorsePower <- as.numeric(gsub(" hp", "", cars$HorsePower))
cars$Maximum.Speed <- as.numeric(gsub(" km/h", "", cars$Maximum.Speed))

# checking the cleaned data for horsepower
class(cars$HorsePower)
summary(cars$HorsePower)

class(cars$Maximum.Speed)
summary(cars$Maximum.Speed)

# firstly histogram for Horse Power

hist(cars$HorsePower,
     main = "Car Horsepower",
     xlab = "Horsepower (hp)",
     ylab = "Frequency")

# Secondly histogram for Total Speed

hist(cars$Maximum.Speed,
     main = "Total Speed (Maximum Speed)",
     xlab = "Maximum speed (km/h)",
     ylab = "Frequency")

# Scatterplot and fitted linear trend line
plot(cars$HorsePower, cars$Maximum.Speed,
     main = "Horsepower and Maximum Speed",
     xlab = "Horsepower (hp)",
     ylab = "Maximum speed (km/h)")

abline(lm(cars$Maximum.Speed ~ cars$HorsePower), col = "red")

# Correlation Analysis
# Pearson correlation test
cor.test(cars$HorsePower,
         cars$Maximum.Speed,
         method = "pearson")

# Spearman correlation test
cor.test(cars$HorsePower,
         cars$Maximum.Speed,
         method = "spearman",
         exact = FALSE)

