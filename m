Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.74.67.63
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797935141;
	b=k+ll9Hik2Buuyjpg+iaySQg1uDc5XHmAvSzhMf+cUWo4A9wl7FNk1MWk74wk6JYtUKnu
	 +C8VawV1KYmyc8FnXznfjavfCiRNVPVXoullqitKIuKqDhn4CVzWw98FSrltjvxJc/kYs
	 KkEN0x7BahAXzH6VtgdnxrmD0MgOrMEJq0z91sB1Ly10ndKpjpIrIDuMbCMlB1NWOEaXe
	 +gv3S1JZ6AYaqKlvlR9jhC5XC2GTB0wIB5q5dnFC18iMkesFP2lopKD93BaUnyB2cRw/t
	 KeFio5i7smxmiJjKAgLJkPwBnnDti1SkQT8u6u44VegY7m1qmtRxOA1pLKr/DbylclA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797935141;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 DKIM-Signature;
	bh=FTfSDiYNb5Ahed3uTiYr77locx8sEe4Ei8nkCLl0TnU=;
	b=mLKtK6rI6IO4fTTr6+qBGqx4BV9uAbRuaNkTJwTpHxNN7d3WCm5TczYz+xwWOtie96rm
	 vbudm7WlOA0MEV2Qc/XYFf7kIQYLfj2hc5K61MM2I2lxbNkQi3bmRM7l9s4czPcwmdDoS
	 OU/Yt3HlU8w9RuVeSoDAh6YNrPt0xgBTtvqfbqCZVdjFN20Y/mciqfXeTG0CUOb9QHdCN
	 h2iQI2/Llr/tLb8z8zmzzb+uU98DIEAvQgWL3XvmRX2AgW2U1Zpjs5Y48uz5ilCExdYH7
	 U/yoLNxci6kOyFyKtNsvreZddfsR8jKTlDc4sbKn1Qg4c5F8ABvm6L6l2zn4WWBMoJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=poczta.fm;
	spf=pass smtp.mailfrom=poczta.fm;
	dkim=pass header.d=poczta.fm header.i=@poczta.fm header.a=rsa-sha256 header.s=dk header.b=hLuN4ADB;
	arc=none smtp.remote-ip=217.74.67.63
Received: from smtpo63.interia.pl (smtpo63.interia.pl [217.74.67.63])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CA42606A68B
	for <syzbot@lists.linux.dev>; Tue, 22 Dec 2026 10:25:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CA42606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=poczta.fm
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=poczta.fm
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=poczta.fm header.i=@poczta.fm header.a=rsa-sha256 header.s=dk header.b=hLuN4ADB
Received: from nr200 (unknown [80.68.231.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by poczta.interia.pl (INTERIA.PL) with ESMTPSA;
	Tue, 22 Dec 2026 11:25:31 +0100 (CET)
Date: Tue, 22 Dec 2026 11:25:28 +0100
From: Slawomir Stepien <sst@poczta.fm>
To: syzbot <syzbot@kernel.org>
Cc: syzkaller-upstream-moderation@googlegroups.com, syzbot@lists.linux.dev
Subject: Re: [PATCH RFC] driver core: bind pre-assigned drivers regardless of
 drivers_autoprobe
Message-ID: <aypQGBk_wQhkEFFc@nr200>
References: <b73ae1ce-daa0-46ac-a67d-300916f56d9e@mail.kernel.org>
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <b73ae1ce-daa0-46ac-a67d-300916f56d9e@mail.kernel.org>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=poczta.fm; s=dk;
	t=1797935132; bh=FTfSDiYNb5Ahed3uTiYr77locx8sEe4Ei8nkCLl0TnU=;
	h=Date:From:To:Subject:Message-ID:MIME-Version:Content-Type;
	b=hLuN4ADBRITsYSm8/OIZFxGn+fuaEwN8LDiWXn2rTJF0zYBZeWgugQrnavWjGKnwh
	 DRjvciCxIXcvvYhOK5/aoBf5EpBUXjFUyZl1QiF3EJ0N1lEvWXwqjOkJsU1yZ1uPU2
	 2FtTpstrZS6S+RCr0h9e+/JJXgsLrnr/s+8IWroU=

Basically the same PATCH has been sent by Vineet Thakran:
https://lore.kernel.org/all/20261220083029.57763-1-vineet789thakran@gmail.com/T/
and has been reviewd by Greg.

One small thing this AI PACTH is doing better is with handling ACPI bus. After commit 57c59c0bda8b
no_drivers can be use to skip ACPI bus, since nothing on it would attach.

so for now:
#syz reject

On gru 18, 2026 17:00, 'syzbot' via syzkaller-upstream-moderation wrote:
> A subsystem can assign dev->driver before registering the device with
> device_add(), as usb_driver_claim_interface() does for secondary USB
> interfaces. Because the device is not yet registered, driver-core binding
> is deferred to device_add(), which calls device_initial_probe() ->
> __device_attach() to invoke device_bind_driver() and attach
> dev->p->knode_driver to the driver's device list.
> 
> Previously, device_initial_probe() gated the entire __device_attach() call
> on sp->drivers_autoprobe. If drivers_autoprobe was disabled on the bus
> before device_add() ran on a device with a pre-assigned dev->driver,
> device_bind_driver() was skipped. That left a registered device with a
> non-NULL dev->driver whose knode_driver remained unattached (n_klist ==
> NULL). On subsequent unbind or device removal, __device_release_driver()
> sees dev->driver and calls klist_remove(&dev->p->knode_driver), causing a
> NULL pointer dereference in klist_put().
> 
> Move the autoprobe check into __device_attach() by adding an autoprobe
> parameter so it only gates bus-driver scanning via bus_for_each_drv(),
> while the pre-assigned dev->driver branch still runs under device_lock(dev)
> to bind the driver or clear dev->driver on failure. Update device_attach()
> to pass true for autoprobe, and change device_initial_probe() to check
> !sp->no_drivers and pass sp->drivers_autoprobe into __device_attach().
> 
> Fixes: b8c5cec23d5c ("Driver core: udev triggered device-<>driver binding")
> Assisted-by: Gemini:gemini-4-hydrogen Gemini:gemini-4-carbon Gemini:gemini-3.8-flash syzbot
> Reported-by: syzbot+cea0030a649d7f1f8039@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=cea0030a649d7f1f8039
> Link: https://syzkaller.appspot.com/ai_job?id=8dc1725b-171c-4a85-89bb-c31bcc7cf860
> To: "Danilo Krummrich" <dakr@kernel.org>
> To: <driver-core@lists.linux.dev>
> To: "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>
> To: "Johan Hovold" <johan@kernel.org>
> To: "Rafael J. Wysocki" <rafael@kernel.org>
> To: "Kay Sievers" <kay.sievers@vrfy.org>
> 
> ---
> diff --git a/drivers/base/dd.c b/drivers/base/dd.c
> index 521232519..a8d1d9665 100644
> --- a/drivers/base/dd.c
> +++ b/drivers/base/dd.c
> @@ -1098,7 +1098,7 @@ static void __device_attach_async_helper(void *_dev, async_cookie_t cookie)
>  	put_device(dev);
>  }
>  
> -static int __device_attach(struct device *dev, bool allow_async)
> +static int __device_attach(struct device *dev, bool allow_async, bool autoprobe)
>  {
>  	int ret = 0;
>  	bool async = false;
> @@ -1118,7 +1118,7 @@ static int __device_attach(struct device *dev, bool allow_async)
>  			device_set_driver(dev, NULL);
>  			ret = 0;
>  		}
> -	} else {
> +	} else if (autoprobe) {
>  		struct device_attach_data data = {
>  			.dev = dev,
>  			.check_async = allow_async,
> @@ -1174,7 +1174,7 @@ static int __device_attach(struct device *dev, bool allow_async)
>   */
>  int device_attach(struct device *dev)
>  {
> -	return __device_attach(dev, false);
> +	return __device_attach(dev, false, true);
>  }
>  EXPORT_SYMBOL_GPL(device_attach);
>  
> @@ -1186,10 +1186,10 @@ void device_initial_probe(struct device *dev)
>  	if (!sp)
>  		return;
>  
> -	if (sp->drivers_autoprobe) {
> -		ret = __device_attach(dev, true);
> +	if (!sp->no_drivers) {
> +		ret = __device_attach(dev, true, sp->drivers_autoprobe);
>  		if (ret == 2)
> -			__device_attach(dev, false);
> +			__device_attach(dev, false, sp->drivers_autoprobe);
>  	}
>  
>  	subsys_put(sp);
> 
> 
> base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24

-- 
Slawomir Stepien
