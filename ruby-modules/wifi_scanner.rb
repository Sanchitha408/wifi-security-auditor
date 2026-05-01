#!/usr/bin/env ruby
require 'open3'

class WifiScanner
  def initialize
    @interfaces = []
    @networks = []
  end

  attr_reader :interfaces, :networks

  def list_interfaces
    output, _ = Open3.capture2('iw dev 2>/dev/null | grep Interface | awk \'{print $2}\'')
    @interfaces = output.lines.map(&:strip).reject(&:empty?)
    
    if @interfaces.empty?
      puts "⚠️  No WiFi interfaces found!"
      puts "💡 WiFi might not be available in this environment"
      return []
    end
    
    puts "📡 Available WiFi Interfaces:"
    @interfaces.each_with_index { |iface, i| puts "  [#{i+1}] #{iface}" }
    @interfaces
  end

  def enable_monitor_mode(interface)
    puts "⚙️  Enabling monitor mode on #{interface}..."
    system("sudo ip link set #{interface} down")
    system("sudo iw #{interface} set monitor none")
    system("sudo ip link set #{interface} up")
    puts "✓ Monitor mode enabled on #{interface}"
  end

  def scan_networks(interface)
    puts "🔍 Scanning for WiFi networks..."
    output, _ = Open3.capture2("sudo iwlist #{interface} scanning 2>/dev/null | grep -E 'ESSID|Quality|Encryption'")
    
    networks = parse_scan_output(output)
    @networks = networks
    
    puts "\n📶 Found #{networks.length} networks:"
    puts "=" * 60
    networks.each_with_index do |net, i|
      puts "[#{i+1}] SSID: #{net[:ssid]}"
      puts "    Quality: #{net[:quality]}"
      puts "    Encryption: #{net[:encryption]}"
      puts "-" * 60
    end
    
    networks
  end

  def parse_scan_output(output)
    networks = []
    current_net = {}
    
    output.lines.each do |line|
      if line.include?('ESSID:')
        current_net[:ssid] = line.split('ESSID:').last.strip.gsub('"', '')
      elsif line.include?('Quality=')
        current_net[:quality] = line.split('Quality=').first.strip
      elsif line.include?('Encryption key:')
        current_net[:encryption] = line.include?('on') ? 'Enabled (WPA/WPA2)' : 'Open'
        networks << current_net unless current_net[:ssid].nil? || current_net[:ssid].empty?
        current_net = {}
      end
    end
    
    networks
  end

  def generate_report(networks)
    report = "WiFi Security Audit Report\n"
    report << "=" * 60 + "\n"
    report << "Date: #{Time.now}\n"
    report << "Networks Found: #{networks.length}\n\n"
    
    vulnerable = networks.select { |n| n[:encryption] == 'Open' }
    report << "⚠️  Open Networks (Vulnerable): #{vulnerable.length}\n"
    vulnerable.each { |n| report << "   - #{n[:ssid]}\n" }
    
    File.write('docs/wifi_scan_report.txt', report)
    puts "\n📄 Report saved to docs/wifi_scan_report.txt"
  end
end

# Main execution
if __FILE__ == $0
  scanner = WifiScanner.new
  scanner.list_interfaces
  
  print "\nEnter interface number: "
  iface_num = gets.chomp.to_i - 1
  
  if scanner.interfaces[iface_num]
    interface = scanner.interfaces[iface_num]
    scanner.enable_monitor_mode(interface)
    networks = scanner.scan_networks(interface)
    scanner.generate_report(networks)
  else
    puts "❌ Invalid interface selection or no interfaces available"
    puts "💡 Note: WiFi scanning requires a physical WiFi adapter"
    puts "💡 If running in VM, WiFi may not be accessible"
  end
end
