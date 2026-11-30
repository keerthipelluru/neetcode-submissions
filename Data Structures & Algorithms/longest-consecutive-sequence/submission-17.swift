class Solution {
    func longestConsecutive(_ nums: [Int]) -> Int {

        // return the longest subsequence of numbers that are exactly 1 greater than the previous number

        // they dont have to be consecutive in the original array

        // for duplicates, you skip them

        var length = 1
        var maxLength = 1

        // sort the array first 
        var sortedArr = nums.sorted()
        if nums.count == 0 {
            return 0
        }
        if nums.count == 1 {
            return 1
        }

        // linearly, go through the sorted array and check the difference (two pointer method)
        var left = 0
        var right  = left + 1
        while left < sortedArr.count - 1 {
          var diff = abs(sortedArr[right] - sortedArr[left])
          if diff == 1 {
            length += 1
            maxLength = max(length, maxLength)
          } else if diff != 0 {
            length = 1
          }
          left += 1
          right += 1
        }







        return maxLength





    }
}
