import Foundation

class Solution {
    func characterReplacement(_ s: String, _ k: Int) -> Int {

        // replace k characters in the string with any other letter to form the longest string that has 1 letter that is different 

        // find frequency of the letters
        // from the highest frequency character, replace the other characters with the same letter k times (or if there are no other characters, stop at k-1 to get distinct character)
        // cannot convert value of type 'Int' to expected argument type 'Character'sourcekitd

        var longest = 0 
        var arr = Array(s)
        var left = 0 
        var right = 0
        var maxfreq = 0
        var countDict: [Character: Int] = [:]
        
        
        while right < arr.count {
          // length of window 
          var windowLen = (right - left) + 1
          // count freq of each letter 
          var window = arr[left...right]
          //calculate frequency of right character 
          countDict[arr[right], default: 0] += 1
          
          // get max freq --> updating the max freq as we get more characters
          maxfreq = max(maxfreq, countDict[arr[right]] ?? 0)

          // valid condition 
          var diff = windowLen - maxfreq
          if diff <= k {
            longest = max(windowLen, longest)
          } else {
            // remove that from the dict to not faco
            countDict[arr[left]]! -= 1
            left += 1
          }
          right += 1
        }


        return longest

    }
}

