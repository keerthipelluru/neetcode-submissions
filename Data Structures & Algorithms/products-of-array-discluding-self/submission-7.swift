class Solution {
    func productExceptSelf(_ nums: [Int]) -> [Int] {

        // product of all the numbers except itself
        // [1,2,4,6] 1 * 2 * 4 * 6 = 48 
        // [48, 24, 12, 8]
        // divide the current number by the whole product 

        var result: [Int] = []
        var nonZero = nums.filter {$0 != 0}
        var totalProduct = nonZero.isEmpty ? 0: nonZero.reduce(1) {$0 * $1}

        var zeroCount = nums.filter {$0 == 0}.count
        if zeroCount > 1 {
          return nums.map {$0 * 0}

        } else{

        



        for num in nums {
          if num == 0 {
            result.append(totalProduct)
          } else {
            if zeroCount >= 1 {
              result.append(0)
            } else {
              result.append(totalProduct / num)
            }
          }


        }
        }


        return result

    }
}

