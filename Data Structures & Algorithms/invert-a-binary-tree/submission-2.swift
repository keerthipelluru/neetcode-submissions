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
    func invertTree(_ root: TreeNode?) -> TreeNode? {

      // using dfs, switch right and left children 

      var node = root
      func dfs(_ node: TreeNode?) {
        // base case 
        if let node = node {
          var temp = node.left
          node.left = node.right
          node.right = temp
          if let left = node.left {
            dfs(left)
          }
          if let right = node.right {
            dfs(right)
          }
        }
        

      }

      dfs(node)

      return node

    }
}


