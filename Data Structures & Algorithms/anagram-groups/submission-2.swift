import Foundation

class Solution {
    func groupAnagrams(_ strs: [String]) -> [[String]] {

      //sort all the strings in strs

      var groupDict: [String: [String]] = [:]
      var groups :[[String]] = []

      for str in strs {

        //sort the str
        var sortedStr = String(str.sorted())
        var strArr: [String] = groupDict[sortedStr] ?? []
        strArr.append(str)
        groupDict[sortedStr] = strArr
    }

    // return the arrays from the groupDict

    for key in groupDict.keys {
      if let arr = groupDict[key] {
        groups.append(arr)
      }
    }

    

    return groups


}
}
