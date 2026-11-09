##################################################################
#
# Function for accelerometer data
#
##################################################################

import numpy as np
import pandas as pd
import math

###################################################################################
# RunningSum Function: revised
# input:[vector]: the vector that you would like to calculate in
#       [length]: the total interval length to sum up
# output: the sum of vector elements with defined interval
# What it does: to calculate the sum of time-series points (with predefined length)
####################################################################################
def RunningSum(vector, length):
   v_long = np.hstack((vector, vector[0:length]))
   v_cumsum = np.hstack((0,np.cumsum(v_long)))
   v_runningSum = np.full(len(v_cumsum),np.nan)
   for i in range(len(v_cumsum)):
      if i < length:
         v_runningSum[i] = np.NAN
      else:
         v_runningSum[i] = v_cumsum[i] - v_cumsum[i-length]
   return v_runningSum

# v = np.array([1,2,3,4,5,6,7,8,9,10])
# v_sum = RunningSum(v,2)
# print(v_sum)

##############################################################################################
# IV [intradaily variability] 
# designed for SeriesGroupby().apply(IV,)
# formula: {[sum (MAD_i+1 - MAD_i)^2] / (N-1)} / {[sum (MAD_i - MAD_mean)^2] / (N)}
# input: series [i.e., a column in a table]
# output: series, or scalar
# what it does: To calculate IV for the given vector
##############################################################################################
def IV(series):
   # N = len(series)
   N = len(series[series.isnull()==False])
   diffSqr = np.nansum(np.power(np.diff(np.array(series)),2)) /(N-1)
   meanSqr = np.nansum(np.power(np.array(series) - np.nanmean(np.array(series)),2)) / N
   if meanSqr != 0:
      IV = diffSqr/meanSqr
   else:
      IV = np.nan

   return IV


##############################################################################################
# IS [Interdaily stability]
# designed for SeriesGroupby().apply(IV,)
# formula: {[sum (MAD_colmean - MAD_mean)^2] / j} / {[sum (MAD_i - MAD_mean)^2] / (N)}
# j: number of data across days
# input: series
# output: series, or scalar
# what it does: To calculate IS for the given vector: minute-by-minute
##############################################################################################
def IS(series):
   n_col = series.shape[1]
   col_mean = np.nanmean(series,axis = 0)
   v = series.to_numpy().flatten()
   n = len(v)
   denominator = np.nansum(np.power(np.array(v) -  np.nanmean(np.array(v)),2)) / n
   numerator = np.nansum(np.power(np.array(col_mean) - np.nanmean(np.array(v)),2)) / n_col
   return numerator/denominator

