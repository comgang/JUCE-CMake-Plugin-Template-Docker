target_sources(Wireless_Monitor_Plugin
    	PRIVATE
        	PluginEditor.cpp
        	PluginProcessor.cpp
)
        
target_include_directories(Wireless_Monitor_Plugin
	PRIVATE
		../headers
)
