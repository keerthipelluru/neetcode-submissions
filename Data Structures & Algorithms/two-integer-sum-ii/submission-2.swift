class Solution {
    func twoSum(_ numbers: [Int], _ target: Int) -> [Int] {

        // numbers in increasing order
        // return two numbers that they add up to a given target number and index1 < index2 
        // they cannot be equal, cannot use the same element twice 

        // [1,2,3,4] target = 3
        // create dict of difference (val, idx)
        // keep track of index position values 

        var result: [Int] = []
        var dict: [Int: Int] = [:]

        // [val , idx]
        for i in 0..<numbers.count {
          dict[numbers[i]] = i
        }

        for j in 0..<numbers.count {
          var diff = target - numbers[j]
          if let idx2 = dict[diff] {
            if idx2 > j {
              return [j+1, idx2 + 1]
            }
          }
        }







        return result






        

        

    }
}
