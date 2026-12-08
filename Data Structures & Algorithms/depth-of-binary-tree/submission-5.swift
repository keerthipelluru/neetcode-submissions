/**
 * Definition for a binary tree node.
 * class TreeNode {
 *     var val: Int
 *     var left: TreeNode?
 *     var right: TreeNode?
 *     init(_ val: Int) {
 *         self.val = val
 *         self.left = nil
 *         self.right = nil
 *     }
 * }
 */

class Solution {
    func maxDepth(_ root: TreeNode?) -> Int {

      // return the longest path from the root to leaf node 
      // use dfs to find the longest path, take max of the nodes along the way

      func dfs(_ node: TreeNode?) -> Int {
        guard let node = node else {
          return 1
        }

        // increase count 

        return max(dfs(node.left)+1, dfs(node.right)+1)



      }

      return dfs(root)-1


    }
}
