class Solution {
    func topKFrequent(_ nums: [Int], _ k: Int) -> [Int] {

        // return the top k frequent elements 
        // need to know the count of the elements 
        // store from high to low

        // dictionary of element --> count 
        // sorted dictionary 

        // store pairs in array and then sort the array from frequency

        var dict: [Int: Int] = [:]

        for num in nums {
          if let count = dict[num] {
            // already exists, increase count 
            dict[num] = count + 1
          } else {
            // first occurence of num 
            dict[num] = 1
          }
        }

        // store pairs into an array and sort based on frequency 
        var result: [(Int, Int)] = []

        //iterate through the dictionary 
        //if elements in result are greater than k, remove the smallest one 
        for (key, val) in dict {
          result.append((key,val))
          
        }

        // sort based on the second element in the pair array 
        result.sort {$0.1 < $1.1}

        // get the last k elements from result 
        var res: [Int] = []
        while res.count < k {
          res.append(result.removeLast().0)

        }


        return res

        


        

        

    }
}

