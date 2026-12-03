{ pkgs, ... }:
{
  config = {
    home-manager.useGlobalPkgs = true;
    home-manager.useUserPackages = true;
    home-manager.users.john = import ./john;
    home-manager.backupFileExtension = "hm-backup";

    users = {
      mutableUsers = false;
      users.root = {
        openssh.authorizedKeys.keys = [
          "ssh-mldsa44-ed25519 AAAAE3NzaC1tbGRzYTQ0LWVkMjU1MTkAAAVAOsiNu9H9P52YN0RKeai6kNrnr245boOrEx9BCXpGUNuMdu+BiUMBtSlVZYMl/wmZi1f7tDN8gWQqip72KPVD2DIofxBXYT9gRhYBIKs8O/Bn4sV/3QknGRpCGCnMDPeR62nc9Je3g88BUCuGJcJQzjwlJYqyRn7XoBVDhqf4SGqThzKz983d6MnJIG72crv8BNSml5dz9zc4YlorvCjfQD1Bu+kA4LbT9kdl90j9I2q54LQuyHxINRlAZI5hllQgSNxnDohA2MkWzyBMssbqKMW6Bu/vJYseoPVySgvih5Cu0AntpWdtJJ50erzkxJKJePIQ+TJj5XynZSLHgjXiF56AcUxvSztzbq/prlZr3HZmjXyUhuCLW1apOVzKs6TnGSUdYEIQKHnoUVFwowQqNqymKoVMwpPMHkBzAW67xYDov3jwvVMYyIemXUKBaKxbYeS3EyQVvMAxKyqAlQBCCtptPPK/EcqquXU6K9Y+/zMD9tPBupn8kQGLPa+yhHy95gqqPcfXcbPw5A1qXjpkhKhRnU3ZrufYNHPmIi4w7+LvzdxWyzq+GfmQq2ie84N4y3dj9wF8S71QZoEsERR4yZ08nCJaYFIv7inZ05b+6k+da2cRsjXcBJH0qzuygjcWetIDnfWwfm7AuGBHXP7qMvt18YXPxPC1NGB+ECX7MVAEDmULgTIp1Jm5HnVBH0QduDtsdM/agusFezRMN+y9Zn82R4esIrA2IQ3HExofc3P+JBrDLaJFulAZ8Ki2LVrn3z+X2gdmIqhkIH4bcHRsLViYKQDhqtFQXmXF1iRpqSSy+vABajmT3aJWwlUI7aMVPS6g1PYS6iCBlInQ+0+nis/j+vMFUlN/RZWz+XV7o292E3cUqyF9GAUraM86YgXyQnhYErLOxWxTIXLH3F/H1MO46+rKIScg7GggHsXY4OwRJISwt8yvm4cZaji8EyaZpwZ5AjOT2WQaEG/23oErNhJfZpMKCMFGJq0lzfPNwxTf8sdMeO/HXz6WQ1/5bleDexDr6t8G4nxMxw4BtTk55vqZFErIbGVMvATVi5G+Xst3e7dmHgdqv188vst3ggLU7C+LVFZL8dUKaluE9dOtPYhRWpbqElzCCfsz8k34wooDxq3ZChISN1pCbJ6HWzEXPeUTdI312iUcKWYWzfAEa8+81XfCpe61oHsmeheGQ9IozWYTiXD0kPJgwV+4LVihNbnOlhdKnYVnxyjHxzfLFkCRwJ20TKbmgSGaYapvrOzoTKUafH15KKGIEVjyH9bHCvwYSiQ1KyhH/Jt/Q++IN5CMv+pwWhlTLFEruTUBhIrKk4Jc4pji4m0JrLq8cTxnC1/kgt5GMIykzCNJDUtfFKm4zwvfjP6HPUFpFRfp5SLgqpKmUvJQkHDvrCfHH9YdVneaBqQ4F65KT3tXXWFuSXrGwDlP9RXDgtmA5CYVWsSJKI0uQVCzN50UuDMcScgEWRQm67lyXSPdVgpWu69MQ+I86WvJYvraO/mbWClTi7jku+vDwkrS1COsAryuKeQrhb8uE6gInpr2BDQU51nuAWHQgll45+DZn3JLfmMfAmlwd8TI4mF5UPBZEY/A/10wrWvaf/e8ihvHLeh0wxz49X7h+elcE3JDeNc5GCOOiXnYQzFXMPJtTSkBjWEZqcG/nMFaSCnX9KGVAzdwQzf0AtavygexrpaRbaMjSDkTTY6eqbKmqxoZ1Ib9n+xVab6cPi247pf9ct/K2XP4b6NriOstaJW4y1tBQ1Zu/Rm1F3UY3ed8J8N+VSnBb9ayZVAt john@curly"
        ];
      };
      users.john = {
        isNormalUser = true;
        home = "/home/john";
        uid = 1000;
        shell = pkgs.zsh;
        extraGroups = [
          "wheel"
          "networkmanager"
          "libvirtd"
          "adbusers"
          "video"
          "wireshark"
          "vboxusers"
        ];
        hashedPassword = "$6$LK8j4pHMaTP$cwfQlA5j3ZXB4XrfDsk1qK9CDCjLlzS3.Y.BXaiW5BrYBPn9uxS7DyxFPZiyfJ5O/wlAdWSMk5DGhr.Zqg50K1";
        openssh.authorizedKeys.keys = [
          "ssh-mldsa44-ed25519 AAAAE3NzaC1tbGRzYTQ0LWVkMjU1MTkAAAVAOsiNu9H9P52YN0RKeai6kNrnr245boOrEx9BCXpGUNuMdu+BiUMBtSlVZYMl/wmZi1f7tDN8gWQqip72KPVD2DIofxBXYT9gRhYBIKs8O/Bn4sV/3QknGRpCGCnMDPeR62nc9Je3g88BUCuGJcJQzjwlJYqyRn7XoBVDhqf4SGqThzKz983d6MnJIG72crv8BNSml5dz9zc4YlorvCjfQD1Bu+kA4LbT9kdl90j9I2q54LQuyHxINRlAZI5hllQgSNxnDohA2MkWzyBMssbqKMW6Bu/vJYseoPVySgvih5Cu0AntpWdtJJ50erzkxJKJePIQ+TJj5XynZSLHgjXiF56AcUxvSztzbq/prlZr3HZmjXyUhuCLW1apOVzKs6TnGSUdYEIQKHnoUVFwowQqNqymKoVMwpPMHkBzAW67xYDov3jwvVMYyIemXUKBaKxbYeS3EyQVvMAxKyqAlQBCCtptPPK/EcqquXU6K9Y+/zMD9tPBupn8kQGLPa+yhHy95gqqPcfXcbPw5A1qXjpkhKhRnU3ZrufYNHPmIi4w7+LvzdxWyzq+GfmQq2ie84N4y3dj9wF8S71QZoEsERR4yZ08nCJaYFIv7inZ05b+6k+da2cRsjXcBJH0qzuygjcWetIDnfWwfm7AuGBHXP7qMvt18YXPxPC1NGB+ECX7MVAEDmULgTIp1Jm5HnVBH0QduDtsdM/agusFezRMN+y9Zn82R4esIrA2IQ3HExofc3P+JBrDLaJFulAZ8Ki2LVrn3z+X2gdmIqhkIH4bcHRsLViYKQDhqtFQXmXF1iRpqSSy+vABajmT3aJWwlUI7aMVPS6g1PYS6iCBlInQ+0+nis/j+vMFUlN/RZWz+XV7o292E3cUqyF9GAUraM86YgXyQnhYErLOxWxTIXLH3F/H1MO46+rKIScg7GggHsXY4OwRJISwt8yvm4cZaji8EyaZpwZ5AjOT2WQaEG/23oErNhJfZpMKCMFGJq0lzfPNwxTf8sdMeO/HXz6WQ1/5bleDexDr6t8G4nxMxw4BtTk55vqZFErIbGVMvATVi5G+Xst3e7dmHgdqv188vst3ggLU7C+LVFZL8dUKaluE9dOtPYhRWpbqElzCCfsz8k34wooDxq3ZChISN1pCbJ6HWzEXPeUTdI312iUcKWYWzfAEa8+81XfCpe61oHsmeheGQ9IozWYTiXD0kPJgwV+4LVihNbnOlhdKnYVnxyjHxzfLFkCRwJ20TKbmgSGaYapvrOzoTKUafH15KKGIEVjyH9bHCvwYSiQ1KyhH/Jt/Q++IN5CMv+pwWhlTLFEruTUBhIrKk4Jc4pji4m0JrLq8cTxnC1/kgt5GMIykzCNJDUtfFKm4zwvfjP6HPUFpFRfp5SLgqpKmUvJQkHDvrCfHH9YdVneaBqQ4F65KT3tXXWFuSXrGwDlP9RXDgtmA5CYVWsSJKI0uQVCzN50UuDMcScgEWRQm67lyXSPdVgpWu69MQ+I86WvJYvraO/mbWClTi7jku+vDwkrS1COsAryuKeQrhb8uE6gInpr2BDQU51nuAWHQgll45+DZn3JLfmMfAmlwd8TI4mF5UPBZEY/A/10wrWvaf/e8ihvHLeh0wxz49X7h+elcE3JDeNc5GCOOiXnYQzFXMPJtTSkBjWEZqcG/nMFaSCnX9KGVAzdwQzf0AtavygexrpaRbaMjSDkTTY6eqbKmqxoZ1Ib9n+xVab6cPi247pf9ct/K2XP4b6NriOstaJW4y1tBQ1Zu/Rm1F3UY3ed8J8N+VSnBb9ayZVAt john@curly"
        ];
        subUidRanges = [
          {
            count = 65534;
            startUid = 100001;
          }
        ];
        subGidRanges = [
          {
            count = 65534;
            startGid = 100001;
          }
        ];
      };
    };
  };
}
