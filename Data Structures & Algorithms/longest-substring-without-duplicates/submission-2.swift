class Solution {
    func lengthOfLongestSubstring(_ s: String) -> Int {

        var result = 0
        // convert string to array
        var arr = Array(s)

        var left = 0 
        var right = 0

        // set of letters 
        var seen: Set<Character> = []
        while right < arr.count {
          if !seen.contains(arr[right]) {
            seen.insert(arr[right])
            result = max(result, right-left+1)
            right += 1
          } else {
            //repeated character 
            // shrink window from the left
            seen.remove(arr[left])
            left += 1
          }

        
        }







        return result 

        

    }
}