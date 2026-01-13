def janken_game
  jankens = ["グー", "チョキ", "パー", "戦わない"]
  
  loop do
    puts "-----------------------"
    puts "じゃんけん..."
    puts "0(グー) 1(チョキ) 2(パー) 3(戦わない)"
    
    input = gets.chomp
    
    unless ["0", "1", "2", "3"].include?(input)
      puts "0、1、2、3のどれかを入力してください"
      next
    end
    
    player_hand = input.to_i
    
    if player_hand == 3
      puts "男なら戦いましょう！"
      next
    end
    
    computer_hand = rand(3)
    
    puts "ホイ！"
    puts "あなた: #{jankens[player_hand]}, 相手: #{jankens[computer_hand]}"
    
    if player_hand == computer_hand
      puts "あいこです。"
      next # じゃんけんループ継続
    elsif (player_hand == 0 && computer_hand == 1) || 
          (player_hand == 1 && computer_hand == 2) || 
          (player_hand == 2 && computer_hand == 0)
      # プレイヤーが勝った場合
      return "player_win" if attimuite_hoi("player_attack")
    else
      # プレイヤーが負けた場合
      return "computer_win" if attimuite_hoi("computer_attack")
    end
  end
end

def attimuite_hoi(status)
  directions = ["上", "下", "左", "右"]
  
  loop do
    puts "-----------------------"
    puts "あっち向いて〜"
    puts "0(上) 1(下) 2(左) 3(右)"
    
    input = gets.chomp
    unless ["0", "1", "2", "3"].include?(input)
      puts "0、1、2、3のどれかを入力してください"
      next
    end
    
    player_dir = input.to_i
    computer_dir = rand(4)
    
    puts "ホイ！"
    puts "あなた: #{directions[player_dir]}, 相手: #{directions[computer_dir]}"
    
    if player_dir == computer_dir
      if status == "player_attack"
        puts "あなたの勝ちです！"
      else
        puts "あなたの負けです..."
      end
      return true # 勝負あり
    else
      puts "引き分け！じゃんけんに戻ります。"
      return false # じゃんけんからやり直し
    end
  end
end

# メイン処理
result = janken_game
puts "ゲームを終了します。"