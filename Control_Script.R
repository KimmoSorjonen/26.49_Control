

############################# BIENVENUE #############################

############# I SOLEMNLY SWEAR THAT I AM UP TO NO GOOD ##############

## Loading packages

library(MASS)
library(metafor)
library(qgraph)

#############
## Data reported by Shi et al. (2026)

n <- 893 ## sample size

rm <- matrix(c( ## correlations
  
  1,0.49,0.52,0.33,0.72,0.39,0.61,0.35,0.53,0.29,0.42,0.3,0.32,0.19,0.42,0.28,0.35,0.2,0.3,0.15,0.26,0.21,0.19,0.12,0.25,0.14,0.22,0.23,
  0.49,1,0.3,0.52,0.41,0.66,0.37,0.57,0.29,0.53,0.21,0.4,0.21,0.26,0.17,0.35,0.17,0.26,0.14,0.27,0.09,0.26,0.08,0.2,0.15,0.23,0.07,0.18,
  0.52,0.3,1,0.37,0.6,0.35,0.59,0.33,0.64,0.3,0.31,0.22,0.54,0.26,0.36,0.27,0.33,0.22,0.41,0.18,0.25,0.16,0.18,0.1,0.22,0.08,0.21,0.18,
  0.33,0.52,0.37,1,0.38,0.57,0.38,0.56,0.34,0.63,0.16,0.24,0.2,0.49,0.16,0.3,0.16,0.26,0.19,0.32,0.04,0.25,0.04,0.18,0.09,0.24,0.04,0.18,
  0.72,0.41,0.6,0.38,1,0.52,0.77,0.45,0.67,0.38,0.44,0.29,0.41,0.28,0.54,0.39,0.39,0.27,0.36,0.25,0.3,0.25,0.25,0.13,0.27,0.16,0.24,0.27,
  0.39,0.66,0.35,0.57,0.52,1,0.46,0.75,0.36,0.67,0.2,0.36,0.26,0.37,0.28,0.53,0.26,0.35,0.22,0.35,0.15,0.35,0.13,0.26,0.17,0.27,0.09,0.31,
  0.61,0.37,0.59,0.38,0.77,0.46,1,0.53,0.68,0.39,0.32,0.24,0.36,0.27,0.4,0.31,0.48,0.32,0.39,0.23,0.26,0.18,0.18,0.04,0.22,0.11,0.21,0.18,
  0.35,0.57,0.33,0.56,0.45,0.75,0.53,1,0.41,0.69,0.17,0.35,0.2,0.32,0.23,0.41,0.29,0.45,0.24,0.35,0.12,0.31,0.04,0.18,0.04,0.14,0.04,0.23,
  0.53,0.29,0.64,0.34,0.67,0.36,0.68,0.41,1,0.45,0.34,0.2,0.42,0.23,0.42,0.26,0.42,0.26,0.6,0.28,0.31,0.24,0.23,0.1,0.26,0.11,0.26,0.2,
  0.29,0.53,0.3,0.63,0.38,0.67,0.39,0.69,0.45,1,0.13,0.23,0.17,0.39,0.2,0.34,0.21,0.33,0.27,0.53,0.14,0.34,0.1,0.23,0.14,0.23,0.08,0.22,
  0.42,0.21,0.31,0.16,0.44,0.2,0.32,0.17,0.34,0.13,1,0.46,0.56,0.29,0.68,0.38,0.6,0.35,0.51,0.24,0.39,0.27,0.29,0.12,0.32,0.2,0.35,0.27,
  0.3,0.4,0.22,0.24,0.29,0.36,0.24,0.35,0.2,0.23,0.46,1,0.33,0.53,0.39,0.7,0.4,0.65,0.29,0.47,0.16,0.35,0.09,0.21,0.15,0.24,0.14,0.27,
  0.32,0.21,0.54,0.2,0.41,0.26,0.36,0.2,0.42,0.17,0.56,0.33,1,0.38,0.63,0.37,0.6,0.31,0.65,0.27,0.32,0.17,0.2,0.07,0.24,0.1,0.3,0.15,
  0.19,0.26,0.26,0.49,0.28,0.37,0.27,0.32,0.23,0.39,0.29,0.53,0.38,1,0.34,0.63,0.39,0.58,0.33,0.67,0.17,0.32,0.11,0.21,0.13,0.25,0.15,0.27,
  0.42,0.17,0.36,0.16,0.54,0.28,0.4,0.23,0.42,0.2,0.68,0.39,0.63,0.34,1,0.55,0.7,0.44,0.6,0.35,0.33,0.21,0.28,0.14,0.27,0.13,0.29,0.2,
  0.28,0.35,0.27,0.3,0.39,0.53,0.31,0.41,0.26,0.34,0.38,0.7,0.37,0.63,0.55,1,0.47,0.74,0.35,0.63,0.2,0.37,0.15,0.31,0.17,0.27,0.15,0.32,
  0.35,0.17,0.33,0.16,0.39,0.26,0.48,0.29,0.42,0.21,0.6,0.4,0.6,0.39,0.7,0.47,1,0.54,0.69,0.39,0.36,0.22,0.23,0.1,0.25,0.17,0.27,0.17,
  0.2,0.26,0.22,0.26,0.27,0.35,0.32,0.45,0.26,0.33,0.35,0.65,0.31,0.58,0.44,0.74,0.54,1,0.38,0.69,0.17,0.34,0.04,0.22,0.1,0.23,0.09,0.25,
  0.3,0.14,0.41,0.19,0.36,0.22,0.39,0.24,0.6,0.27,0.51,0.29,0.65,0.33,0.6,0.35,0.69,0.38,1,0.42,0.35,0.26,0.24,0.13,0.28,0.16,0.28,0.17,
  0.15,0.27,0.18,0.32,0.25,0.35,0.23,0.35,0.28,0.53,0.24,0.47,0.27,0.67,0.35,0.63,0.39,0.69,0.42,1,0.22,0.4,0.1,0.25,0.15,0.27,0.14,0.3,
  0.26,0.09,0.25,0.04,0.3,0.15,0.26,0.12,0.31,0.14,0.39,0.16,0.32,0.17,0.33,0.2,0.36,0.17,0.35,0.22,1,0.47,0.56,0.24,0.47,0.23,0.74,0.42,
  0.21,0.26,0.16,0.25,0.25,0.35,0.18,0.31,0.24,0.34,0.27,0.35,0.17,0.32,0.21,0.37,0.22,0.34,0.26,0.4,0.47,1,0.33,0.56,0.26,0.44,0.38,0.7,
  0.19,0.08,0.18,0.04,0.25,0.13,0.18,0.04,0.23,0.1,0.29,0.09,0.2,0.11,0.28,0.15,0.23,0.04,0.24,0.1,0.56,0.33,1,0.4,0.53,0.27,0.54,0.31,
  0.12,0.2,0.1,0.18,0.13,0.26,0.04,0.18,0.1,0.23,0.12,0.21,0.07,0.21,0.14,0.31,0.1,0.22,0.13,0.25,0.24,0.56,0.4,1,0.2,0.46,0.21,0.49,
  0.25,0.15,0.22,0.09,0.27,0.17,0.22,0.04,0.26,0.14,0.32,0.15,0.24,0.13,0.27,0.17,0.25,0.1,0.28,0.15,0.47,0.26,0.53,0.2,1,0.46,0.54,0.25,
  0.14,0.23,0.08,0.24,0.16,0.27,0.11,0.14,0.11,0.23,0.2,0.24,0.1,0.25,0.13,0.27,0.17,0.23,0.16,0.27,0.23,0.44,0.27,0.46,0.46,1,0.24,0.48,
  0.22,0.07,0.21,0.04,0.24,0.09,0.21,0.04,0.26,0.08,0.35,0.14,0.3,0.15,0.29,0.15,0.27,0.09,0.28,0.14,0.74,0.38,0.54,0.21,0.54,0.24,1,0.37,
  0.23,0.18,0.18,0.18,0.27,0.31,0.18,0.23,0.2,0.22,0.27,0.27,0.15,0.27,0.2,0.32,0.17,0.25,0.17,0.3,0.42,0.7,0.31,0.49,0.25,0.48,0.37,1),nrow=28)


dfall <- mvrnorm(n=n,mu=rep(0,28),Sigma=rm,empirical=T) ## generated data with all variables

df1 <- data.frame(dfall[,seq(1,27,2)]) ## data, time 1
df2 <- data.frame(dfall[,seq(2,28,2)]) ## data, time 2

names(df1) <- names(df2) <- ## naming the variables
  c("PWL","PGI","PSI","PSC","PAI",
    "MWL","MGI","MSI","MSC","MAI",
    "LC","WI","ES","IE")

#######################
## The MultiNet function
## taking two data sets,
## a vector of names (optional),
## a vector of colors,
## and a vector of letter locations (optional) as input

MultiNet <- function(data1,data2,namevec=names(data1),colvec,legvec=rep("topleft",4)){
  
  datadiff <- data2-data1 ## difference scores
  
  datamat1 <- datamat2 <- datamat3 <- datamat4 <- datamat5 <- vector() ## to be filled below
  
  for(x in 1:ncol(data1)){ ## looping through all variables as x
    
    datarow1 <- datarow2 <- datarow3 <- datarow4 <- datarow5 <- vector() ## to be filled below
    
    for(d in 1:ncol(datadiff)){ ## looping through difference scores
      
      if(x==d){ ## if outcome = x
        eff1 <- eff2 <- eff3 <- eff4 <- 0
        i2 <- NA}
      
      if(x!=d){ ## if outcome not equal to x
        
        fit1 <- lm(datadiff[,d] ~ data1[,x]+data1[,d]) ## model 1
        fit2 <- lm(datadiff[,d] ~ data1[,x]+data2[,d]) ## model 2
        fit3 <- lm(datadiff[,d] ~ data1[,x]) ## model 3
        
        pv1 <- summary(fit1)$coefficients[2,4] ## p-value 1
        pv2 <- summary(fit2)$coefficients[2,4] ## p-value 2
        pv3 <- summary(fit3)$coefficients[2,4] ## p-value 3
        
        eff1.temp <- fit1$coefficients[2] ## effect 1
        eff2.temp <- fit2$coefficients[2] ## effect 2
        eff3.temp <- fit3$coefficients[2] ## effect 3
        
        se1 <- summary(fit1)$coefficients[2,2] ## se 1
        se2 <- summary(fit2)$coefficients[2,2] ## se 2
        se3 <- summary(fit3)$coefficients[2,2] ## se 3
        
        ball <- c(eff1.temp,eff2.temp,eff3.temp) ## all effects
        seall <- c(se1,se2,se3) ## all standard errors
        
        b.fish <- 0.5*log((1+ball)/(1-ball)) ## Fisher's transformation of effects
        se.fish <- 0.5*log((1+seall)/(1-seall)) ## Fisher's transformation of SE
        
        ###### Following Bartos et al.
        
        w <- 1/3 ## equal weight to the three effects
        random1 <- rma(yi=b.fish, vi=se.fish^2)
        res <- rma(yi=b.fish, vi=(se.fish^2)/w, tau=random1$tau2)
        
        ######
        
        pv4 <- res$pval ## p-value for meta-effect
        pred <- predict(res, transf=transf.ztor) ## transforms back from Fisher's
        eff4.temp <- pred$pred ## meta-effect
        
        i2 <- round(res$I2,4) ### a measure of heterogeneity 
        
        ## printing the meta-effect if it is significant
        
        if(pv4<0.05) print(paste("x=",namevec[x],"; y=",namevec[d],
                                 "; b=",round(eff4.temp,3),"; low=",round(pred$ci.lb,3),
                                 "; upp=",round(pred$ci.ub,3),"; p=",round(pv4,4), sep=""))
        
        #############
        
        eff1 <- ifelse(pv1<0.05,eff1.temp,0) ## rounding, effect 1
        eff2 <- ifelse(pv2<0.05,eff2.temp,0) ## rounding, effect 2
        eff3 <- ifelse(pv3<0.05,eff3.temp,0) ## rounding, effect 3
        eff4 <- ifelse(pv4<0.05,eff4.temp,0) ## rounding, effect 4
      }
      
      datarow1 <- c(datarow1,eff1) ## adding effect 1 to a vector
      datarow2 <- c(datarow2,eff2) ## adding effect 2 to a vector
      datarow3 <- c(datarow3,eff3) ## adding effect 3 to a vector
      datarow4 <- c(datarow4,eff4) ## adding effect 4 to a vector
      
      datarow5 <- c(datarow5,i2) ## heterogeneity
    }
    
    datamat1 <- rbind(datamat1,datarow1) ## adding vector to a matrix
    datamat2 <- rbind(datamat2,datarow2) ## adding vector to a matrix
    datamat3 <- rbind(datamat3,datarow3) ## adding vector to a matrix
    datamat4 <- rbind(datamat4,datarow4) ## adding vector to a matrix
    
    datamat5 <- rbind(datamat5,datarow5) ## heterogeneity
  }
  
  ## naming rows and columns in the matrices
  
  row.names(datamat1) <- row.names(datamat2) <-
    row.names(datamat3) <- row.names(datamat4) <-
    row.names(datamat5) <-  
    colnames(datamat1) <- colnames(datamat2) <-
    colnames(datamat3) <- colnames(datamat4) <- 
    colnames(datamat5) <- namevec
  
  datalist.tot <- list(datamat1,datamat2,datamat3,datamat4,datamat5)
  datalist <- list(datamat1,datamat2,datamat3,datamat4) ## list with all matrices
  
  mx <- max(unlist(lapply(datalist,function(m) max(abs(m))))) ## the strongest effect
  
  par(mar=c(0,0,0,0), oma=c(1,1,1,1), mfrow=c(2,2)) ## setting margins and layout
  
  for(mod in 1:4){ ## the four panels in the figure
    
    ## printing the network graph
    
    qgraph(datalist[[mod]], labels=namevec, asize=6, theme="colorblind", maximum=mx,
           palette="colorblind", legend=F, color=colvec, 
           node.width=1.5, edge.width=2, edge.labels=F, diag=F)
    
    legend(legvec[mod], title=LETTERS[mod], legend="", bty="n", cex=1.5) ## panel letter
    
    box(,col="gray") ## box around plot
    
  }
  
  return(datalist.tot) ## the function returns the five matrices
}

#######################
## Applying MultiNet  on data
## simulating the data used by Shi et al.

colvec <- c(rep("orange",5),rep("lightgreen",5),rep("skyblue",4))

legvec <- c("topleft","topleft","topleft","topleft")

res <- MultiNet(data1=df1,data2=df2,colvec=colvec, legvec=legvec) ## applying MultiNet

res ## a look at the matrices


########################## MISCHIEF MANAGED #########################

############################# AU REVOIR #############################


