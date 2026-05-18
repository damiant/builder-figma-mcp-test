Use Claude Code CLI
Add plugin with `claude plugin install figma@claude-plugins-official`
Use `/plugin` to authenticate

Prompt:
```
Implement https://www.figma.com/design/hJbvFXYX9XJkTCELTd5LYw/Untitled?node-id=1-498&t=uYvTTFmnbyRJrCPQ-4 then                                                  
  https://www.figma.com/design/hJbvFXYX9XJkTCELTd5LYw/Untitled?node-id=1-386&t=uYvTTFmnbyRJrCPQ-4 then                                                            
  https://www.figma.com/design/hJbvFXYX9XJkTCELTd5LYw/Untitled?node-id=1-337&t=uYvTTFmnbyRJrCPQ-4 then                                                            
  https://www.figma.com/design/hJbvFXYX9XJkTCELTd5LYw/Untitled?node-id=1-250&t=uYvTTFmnbyRJrCPQ-4 then                                                            
  https://www.figma.com/design/hJbvFXYX9XJkTCELTd5LYw/Untitled?node-id=1-196&t=uYvTTFmnbyRJrCPQ-4  
```

This implements and builds the blank xcode project
then runs it
Visually verify each of the 5 screens via simulator
20+ minutes and 96k tokens
Visual verification fixed responsive issues.