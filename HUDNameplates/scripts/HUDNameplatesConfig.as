package
{
   import Shared.GlobalFunc;
   import utils.Parser;
   
   public class HUDNameplatesConfig
   {
      
      private static var _config:Object;
      
      public function HUDNameplatesConfig()
      {
         super();
      }
      
      public static function get() : Object
      {
         return _config;
      }
      
      public static function init(jsonObject:*) : Object
      {
         var config:* = jsonObject;
         if(!config.players)
         {
            config.players = {};
            config.players.enabled = false;
            config.players.showSelf = false;
            config.players.showDowned = true;
            config.players.showFriends = true;
            config.players.showTeammates = true;
            config.players.showTeammatesInDopExpoRaid = true;
            config.players.minimizeEventOther = true;
            config.players.hideEventOther = false;
            config.players.hideOther = false;
            config.players.hideLevel = false;
            config.players.hideTitle = true;
            config.players.hidePublicTeams = true;
            config.players.hideInConversation = true;
            config.players.customColors = {"enabled":false};
            config.players.customFormats = {"enabled":false};
         }
         else
         {
            config.players.enabled = Parser.parseBoolean(config.players.enabled,false);
            config.players.showSelf = Parser.parseBoolean(config.players.showSelf,false);
            config.players.showDowned = Parser.parseBoolean(config.players.showDowned,true);
            config.players.showFriends = Parser.parseBoolean(config.players.showFriends,true);
            config.players.showTeammates = Parser.parseBoolean(config.players.showTeammates,true);
            config.players.showTeammatesInDopExpoRaid = Parser.parseBoolean(config.players.showTeammatesInDopExpoRaid,true);
            config.players.minimizeEventOther = Parser.parseBoolean(config.players.minimizeEventOther,true);
            config.players.hideEventOther = Parser.parseBoolean(config.players.hideEventOther,false);
            config.players.hideOther = Parser.parseBoolean(config.players.hideOther,false);
            config.players.hideLevel = Parser.parseBoolean(config.players.hideLevel,false);
            config.players.hideTitle = Parser.parseBoolean(config.players.hideTitle,true);
            config.players.hidePublicTeams = Parser.parseBoolean(config.players.hidePublicTeams,true);
            config.players.hideInConversation = Parser.parseBoolean(config.players.hideInConversation,true);
            config.players.customColors = config.players.customColors || {"enabled":false};
            if(config.players.customColors.enabled)
            {
               config.players.customColors.defaultColor = uint(Parser.parsePositiveNumber(config.players.customColors.defaultColor,GlobalFunc.COLOR_TEXT_BODY));
               config.players.customColors.teamColor = uint(Parser.parsePositiveNumber(config.players.customColors.teamColor,GlobalFunc.COLOR_TEXT_HEADER));
               config.players.customColors.hostileColor = uint(Parser.parsePositiveNumber(config.players.customColors.hostileColor,GlobalFunc.COLOR_TEXT_ENEMY));
               config.players.customColors.friendColor = uint(Parser.parsePositiveNumber(config.players.customColors.friendColor,GlobalFunc.COLOR_TEXT_HEADER));
               config.players.customColors.textChatColor = uint(Parser.parsePositiveNumber(config.players.customColors.textChatColor,1474479));
               config.players.customColors.textChatClanColor = uint(Parser.parsePositiveNumber(config.players.customColors.textChatClanColor,13545954));
               config.players.customColors.publicTeamTypeColors = config.players.customColors.publicTeamTypeColors || {};
            }
            config.players.customFormats = config.players.customFormats || {"enabled":false};
            if(config.players.customFormats.enabled)
            {
               config.players.customFormats.formats = config.players.customFormats.formats || {};
               config.players.customFormats.teamTypeFormats = config.players.customFormats.teamTypeFormats || {};
            }
         }
         if(!config.teamPanel)
         {
            config.teamPanel = {};
            config.teamPanel.enabled = false;
            config.teamPanel.hideTitle = true;
            config.teamPanel.hideLevel = false;
            config.teamPanel.hideSharedPerk = false;
            config.teamPanel.hideInConversation = true;
            config.teamPanel.hideInDailyOp = false;
            config.teamPanel.hideInExpedition = false;
            config.teamPanel.hideInRaid = false;
         }
         else
         {
            config.teamPanel.enabled = Parser.parseBoolean(config.teamPanel.enabled,false);
            config.teamPanel.hideTitle = Parser.parseBoolean(config.teamPanel.hideTitle,true);
            config.teamPanel.hideLevel = Parser.parseBoolean(config.teamPanel.hideLevel,false);
            config.teamPanel.hideSharedPerk = Parser.parseBoolean(config.teamPanel.hideSharedPerk,false);
            config.teamPanel.hideInConversation = Parser.parseBoolean(config.teamPanel.hideInConversation,true);
            config.teamPanel.hideInDailyOp = Parser.parseBoolean(config.teamPanel.hideInDailyOp,false);
            config.teamPanel.hideInExpedition = Parser.parseBoolean(config.teamPanel.hideInExpedition,false);
            config.teamPanel.hideInRaid = Parser.parseBoolean(config.teamPanel.hideInRaid,false);
         }
         if(!config.pets)
         {
            config.pets = {};
            config.pets.enabled = false;
            config.pets.showOnlyIfWounded = false;
            config.pets.showOnlyBelowHP = 0;
            config.pets.showName = true;
            config.pets.showIcon = true;
            config.pets.showLevel = true;
            config.pets.showBackground = true;
            config.pets.showHealthBarOnlyBelowHP = 0;
            config.pets.showHealthBar = true;
            config.pets.textColor = GlobalFunc.COLOR_TEXT_HEADER;
         }
         else
         {
            config.pets.enabled = Parser.parseBoolean(config.pets.enabled,false);
            config.pets.showOnlyIfWounded = Parser.parseBoolean(config.pets.showOnlyIfWounded,false);
            config.pets.showOnlyBelowHP = Parser.parsePositiveNumber(config.pets.showOnlyBelowHP,0);
            config.pets.showName = Parser.parseBoolean(config.pets.showName,true);
            config.pets.showIcon = Parser.parseBoolean(config.pets.showIcon,true);
            config.pets.showLevel = Parser.parseBoolean(config.pets.showLevel,true);
            config.pets.showBackground = Parser.parseBoolean(config.pets.showBackground,true);
            config.pets.showHealthBarOnlyBelowHP = Parser.parsePositiveNumber(config.pets.showHealthBarOnlyBelowHP,0);
            config.pets.showHealthBar = Parser.parseBoolean(config.pets.showHealthBar,true);
            config.pets.textColor = uint(Parser.parsePositiveNumber(config.pets.textColor,GlobalFunc.COLOR_TEXT_HEADER));
         }
         _config = config;
         return _config;
      }
   }
}

