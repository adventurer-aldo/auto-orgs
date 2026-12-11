class Sunny
  BOT.ready do
    BOT.send_message(Setting.host_chat_channel_id, '# <a:torch:1400359863393062952> Sunny, the singing bot, is ready to go! <a:torch:1400359863393062952>')
    BOT.game = 'Getting ready...'
  end

  BOT.command :store do |event, *args|
    return "You didn't upload anything in your message!" unless event.message.attachments.size.positive?
    return "You didn't write a filename!" unless args.size.positive?
    
    Shrine.storages[:store].upload(URI.parse(event.message.attachments[0].url), args.join(''))
  end
  
  BOT.command :retrieve do |event, *args|
    return "You didn't write a filename!" unless args.size.positive?

    event.channel.send_file(Shrine.storages[:store].open(args.join('')), filename: args.join(''))
  end

  BOT.command :aaa do |event|
    test = BOT.channel(1434870641156423832)
    conn = BOT.voice_connect(1434870641156423832)
    puts("Yeah. We go.")
    file = Shrine.storages[:store].open("tally_test.dca")
    conn.play_dca(file)
    conn.play_dca(file)
    BOT.send_message(Setting.host_chat_channel_id, "Looks like it's time to boil up.")
    conn.destroy
  end
  
  BOT.command :checkmarks do |event|
  channel = BOT.channel(1378044547287879731)
  marks = ['✅', '✔', '☑']
  before = nil
  lines = []

  loop do
    batch = channel.history(100, before)
    break if batch.empty?
    batch.each do |m|
      next unless marks.any? { |c| m.content.include?(c) }
      lines << "[#{m.timestamp.utc}] #{m.author.username}: #{m.content}"
    end
    before = batch.last.id
  end

  Tempfile.create(['checkmarks', '.txt']) do |f|
    f.write(lines.join("\n"))
    f.flush
    f.rewind
    event.send_file(f, caption: "#{lines.size} messages with a checkmark", filename: 'checkmarks.txt')
  end
  nil
end
end
