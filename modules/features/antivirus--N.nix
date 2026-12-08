{ ... }:

{
  flake.nixosModules.antivirus =
    { pkgs, ... }:
    {
      environment.systemPackages = with pkgs; [
        clamtk # Front-end ClamAV GUI
      ];

      services.clamav = {
        clamonacc.enable = true;

        daemon = {
          enable = true;

          settings = {
            # ArchWiki Additional Recommendations
            ## See: https://wiki.archlinux.org/title/ClamAV#Configuration
            LogTime = true;
            ExtendedDetectionInfo = true;
            MaxDirectoryRecursion = 20;

            ## Malware Definitions
            DetectPUA = true;
            HeuristicAlerts = true;
            ScanPE = true;
            ScanELF = true;
            ScanOLE2 = true;
            ScanPDF = true;
            ScanSWF = true;
            ScanXMLDOCS = true;
            ScanHWP3 = true;
            ScanOneNote = true;
            ScanMail = true;
            ScanHTML = true;
            ScanArchive = true;
            Bytecode = true;
            AlertBrokenExecutables = true;
            AlertBrokenMedia = true;
            AlertEncrypted = true;
            AlertEncryptedArchive = true;
            AlertEncryptedDoc = true;
            AlertOLE2Macros = true;
            AlertPartitionIntersection = true;

            # Symlinks
            FollowFileSymlinks = true;
            FollowDirectorySymlinks = true;

            # On-Access Scanning
            OnAccessDisableDDD = true;
            OnAccessPrevention = true;
            OnAccessExtraScanning = true;
            OnAccessExcludeRootUID = false;
          };
        };

        scanner = {
          enable = false;
          interval = "monthly";

          scanDirectories = [
            "/home"
            "/var/lib"
            "/etc"
          ];
        };

        # Official database
        updater = {
          enable = true;
          interval = "weekly";
          frequency = 6;
        };

        # Additional "freshly caught" non-official sources
        fangfrisch = {
          enable = true;
          interval = "weekly";
        };
      };
    };
}
