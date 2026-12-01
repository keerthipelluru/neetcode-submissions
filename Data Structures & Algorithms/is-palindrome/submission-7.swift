class Solution {
    func isPalindrome(_ s: String) -> Bool {

        // reads same forwards and backwards
        // case insensitive and ignores non-alphanumeric characters

        // remove non alpha characters, turn characters to lowercase 
        // use double pointers 

        var newStr = s.lowercased().filter {$0.isLetter || $0.isNumber}
        // convert to an array of characters
        var arr = Array(newStr)
        var left = 0
        var right = arr.count - 1

        while left < right {
          if arr[right] != arr[left] {
            return false
          }
          left += 1
          right -= 1
        }






        return true

    }
}