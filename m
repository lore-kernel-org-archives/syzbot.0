Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798450344;
	b=MoPnOzVxIMX+MAVCL6d0pf82AtfsVtioKyLjKmhSFevhUhZmyNZ72S9pvSix9MMKDWL3
	 wrSKbRvP2PBRqtmrWkKk+d/VHhEeP2hZaEgji2QUgUFRncXMgf62zXmRmTWgwx/gTBJ4+
	 5KZZK1V5mxV2RkKAskgJonrKXyE7hFozaLYvK4WgHR6+/jNXqjDKJh2iWiZLkb22b6NyQ
	 D/mTyDWAxbIFPopvw37KYvyvjZ//jC3bwks2CA5+9e5Dxfww+YGMOypgJoZBhB0xGOQq6
	 hUaz2aur4tiqAIT2Rn1ElVevc76bEt5fF2v1DOyUdAlZZDxZAeeNVN6ehJvLsLTup1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798450344;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=PeAEOtx+m82PHkMt/vgzc9p+kdqn5zRYSl8bG7TbimY=;
	b=pD5/wOdN7Dwu2bRj5iu44VebSUWh39jmrcMV9O3s9ZMjjKLSGxg5EwQo7eJh78TXqtc2
	 O7Ymzc1P6godb7qiNyS6y5kzC4u5gf1ZBcDO43McRGxsKa1gFG+XRiq5hyLsu0bNyq05N
	 2MzAeKvK2LZ/Cq2clQKJb6Wg4avf00h9LbKdAbJ+9N9j7hrFc7CD3FTVjtAspR+/KRpEx
	 BfZnHKqIANaOVy8kFNyXHiESNOFegyoamqAkJBOlOs19l9ziRgFxnKQPkMNaBOBSIbPo7
	 7oFHhpd2YZtUACekhUvj97S5JuJUSjr2gieNaO2iN3WaHfo0pnnwFjodKGU5A8xP4CQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gsBsNHko;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88A39606A31F
	for <syzbot@lists.linux.dev>; Mon, 28 Dec 2026 09:32:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88A39606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gsBsNHko
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c566b9e2899so824085266b.0
        for <syzbot@lists.linux.dev>; Mon, 28 Dec 2026 01:32:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798450342; x=1799055142; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PeAEOtx+m82PHkMt/vgzc9p+kdqn5zRYSl8bG7TbimY=;
        b=gsBsNHkoDq0nD71wmcoxY+ktdZ5JjNpHNbyKhf+B9QI8ctIeEe0IjPng7BgDype5KK
         sgPFx9ejBqBUrt0yZ2bk8ErDrD35sKtOd2igUnNoL4wleuHrP70t3UVKM0RFpvgwntqR
         NtRHX4+mYAnQwHytnUYb3UWAFmEQxsb8cqA3uoSc9eprw7G0XtXngaYt/g6F1TEiPUhF
         /XFpp+eE67UV6hks0H9CEAt9qvCPFHfCtjHnr2OIKOg4l8XM4UVh9oYQyijh3ocgpvwO
         ce7vr3zZmQ6IQxEFmzIRggObERtYZWMLv0aVoiRSShLPlsxlNoTlKRSAAJPcqKWAP3mM
         u3Pw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798450342; x=1799055142;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PeAEOtx+m82PHkMt/vgzc9p+kdqn5zRYSl8bG7TbimY=;
        b=WM05hELjdKLwx8EjC4bsMOx0as5WOagKLVXatCYZkN/PKTpJQxlu2omMqOnYpcIidr
         1lFweyJBK24w/+JLkOZwEyzBAm5Lb5byUCQ9cmEZJPOLarIQT03SWH2ECZH4f5Mh6By+
         8mnnx5D5MeWbey2QFQtzEEo59xed5hzeQdFLOgMKD1i/arvLdvV592G+f3wlrfdnqPAt
         7f88hjFuJOMxrQnIv/f43zo5K2SiYQwGEu5gGYWatxLVqazlArQIlVuAt6deveLZ1Pxl
         rGmme/hp8DKnxJf2rtoOCKtA3tD7g+8HdSMd+ha5iQHtJA90O7LbvEiBwXf/+gT2ikk/
         K8sA==
X-Forwarded-Encrypted: i=1; AL+hErGlF1v+h+MxyXkGZfJj7Jlt9GuklUntWLCZRfvLTlhHdjbVNpr9PjeVTEU4+Z1QN6FC54FXfFw=@lists.linux.dev
X-Gm-Message-State: AB4q+uHLVbvkB3Fe5Q0qvLAZVAPxxUatKNKPyfzc2YxgbY2dIU2H1NIE
	dgCLvQ0Vi1jk36GWUNZpveBa0FHYRsT5tDdynf0y+i3Azji23ApY4y88
X-Gm-Gg: AZFdTZf1YFSJ/YARB/c/3qcwP6gm8RtrrjfFQejx0waB93DHpDEpgiQNwkyri5MuySa
	ddhsXBs+nagUbEUINHQgXB9K31wILX1SZ65vV+hrFMHLrpVlzd46uQGYGGNCuLKtXCsPlpGRIQ0
	xDPxTwd9oRVxGwuynkNaiZtyKkaLpC+Ks0CPbOt7bioVhMrUcHkGKFlXqy1lsz5czVeslRKn3Vj
	MiaiZ/zsFqSeiN56azIKiGHCkuE9FsQoCkuyfZY8vVEpYjy+7FslqF86Dab1+vB1nyle2O5UxJZ
	17mQGkh2L5sQwxyI7Mki/IAEwwrib3nN3Mqzo3xVIMHIdCJ8gmb6inVa/2iL5Fx6W5PipEtcecp
	FJty6e+YPVVoU4bwWmBDXwCtzWWiycjCpBA7yfJ4vuR8KPxKhAefzm4P5mSOMyowfRfDjLJ/0MU
	ap/hlaw4cI6tyNsCcgo0QFQ71m6DM/55+wGC0eXaYKlOaVqU9hG6Mib9udyw9vctwHc6JfvH7Jq
	GaRcIRlKRO2FRnwbr/e41YMDUoPDqgDl3WdEW0a6TV1apsdMAT6X7l1rrnaYZHUgg8DnhxlTghK
	YFsFfwkCuAisDP+8o0BaMM58k8TLL4HjJEQwrWmbZR0XN/V4fWS+nb4cSxGeesxjmftyrg/eiIP
	UDUZZZ6YfYoOfTegrC5M+dj1qqNJGrLmOijyHDuuVfzzZFsLzMB4FRu6QORZVnaSCbc6/tlCUmu
	VEvcM8wbY9NhIvo8vxebnjjvV265/r2rnqRzRc96gpi3ddoOa1s9OZjEKbI85KiXHuBoO87KuFv
	ShywIPUyAvK
X-Received: by 2002:a17:907:96aa:b0:c55:8c17:377c with SMTP id a640c23a62f3a-c59ea5fea03mr1168401466b.4.1798450341730;
        Mon, 28 Dec 2026 01:32:21 -0800 (PST)
Received: from [192.168.100.100] (87-205-15-91.static.ip.netia.com.pl. [87.205.15.91])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5cbd64sm769592366b.21.2026.12.28.01.32.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 01:32:21 -0800 (PST)
Message-ID: <228ce1c2-03cd-4c63-b889-269e819589df@gmail.com>
Date: Mon, 28 Dec 2026 10:32:20 +0100
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFC v2] media: dvb-core: fix dangling feed->ts pointer on
 start failure
To: syzbot <syzbot@kernel.org>, syzkaller-upstream-moderation@googlegroups.com
Cc: nogikh@google.com, syzbot@lists.linux.dev
References: <bd455dc5-39e7-4107-811e-afb2d9215112@mail.kernel.org>
From: Krystian Kaniewski <krystianmkaniewski@gmail.com>
Content-Language: en-US
In-Reply-To: <bd455dc5-39e7-4107-811e-afb2d9215112@mail.kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/17/26 11:36, syzbot wrote:
> In dvb_dmxdev_start_feed(), allocate_ts_feed() writes the allocated TS feed
> directly into feed->ts before tsfeed->set() and tsfeed->start_filtering()
> are called. tsfeed->set() can fail not only for a PID above DMX_MAX_PID,
> but also for a valid PID when another feed already holds the decoder slot
> of the requested PES type. When set() or start_filtering() fails,
> release_ts_feed() marks the demux feed slot as DMX_STATE_FREE without
> clearing feed->ts, and dvb_dmxdev_filter_stop() returns immediately because
> filter->state is still DMXDEV_STATE_SET.
> 
> As a result, a failed PES filter start leaves a dangling feed->ts pointer
> on the filter. The released feed slot is handed out again, for example as
> the section feed of another open file. A subsequent DMX_REMOVE_PID ioctl on
> the first filter sees filter->state >= DMXDEV_STATE_SET and feed->ts !=
> NULL, so dvb_dmxdev_remove_pid() stops and releases that active section
> feed. Closing the files later then runs into an empty filter list and
> triggers a NULL-pointer dereference (stack segment fault under KASAN) in
> dmx_section_feed_release_filter().
> 
> Stage the allocated TS feed in a local tsfeed variable in
> dvb_dmxdev_start_feed() and assign feed->ts only after allocate_ts_feed(),
> set(), and start_filtering() all succeed. Also update
> dvb_dmxdev_remove_pid() to delete and free the matching feed entry even
> when feed->ts is NULL, so DMX_REMOVE_PID now also removes a PID of a filter
> that is set up but not running.
> 
> Fixes: 1cb662a31449 ("V4L/DVB (12275): Add two new ioctls: DMX_ADD_PID and DMX_REMOVE_PID")
> Assisted-by: Gemini:gemini-4-hydrogen Gemini:gemini-4-carbon Gemini:gemini-3.8-flash syzbot
> Reported-by: syzbot+0529a977539b72cc00f1@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=0529a977539b72cc00f1
> Link: https://syzkaller.appspot.com/ai_job?id=0d36254c-ea4d-454f-a4e3-0721940bb14e
> To: <linux-media@vger.kernel.org>
> To: "Mauro Carvalho Chehab" <mchehab@kernel.org>
> To: "Andreas Oberritter" <obi@linuxtv.org>
> Cc: "Hans Verkuil" <hverkuil@kernel.org>
> Cc: "Rituparna Warwatkar" <rwarwatkar@gmail.com>
> 
> ---
> v2:
> - Drop the dvbdmx_allocate_ts_feed() change in
> drivers/media/dvb-core/dvb_demux.c
> - Drop the dvb_dmxdev_filter_start() unwind change in
> drivers/media/dvb-core/dmxdev.c
> - Update dvb_dmxdev_remove_pid() to also delete and free matching feed
> entries when feed->ts is NULL
> 
> v1:
> https://lore.kernel.org/all/68d8016f-dcd8-432d-a29f-c377ef0d5d2c@mail.kernel.org/T/
> ---
> diff --git a/drivers/media/dvb-core/dmxdev.c b/drivers/media/dvb-core/dmxdev.c
> index 6a825d9ba..768afc615 100644
> --- a/drivers/media/dvb-core/dmxdev.c
> +++ b/drivers/media/dvb-core/dmxdev.c
> @@ -641,12 +641,11 @@ static int dvb_dmxdev_start_feed(struct dmxdev *dmxdev,
>  	else if (otype == DMX_OUT_TAP)
>  		ts_type |= TS_PACKET | TS_DEMUX | TS_PAYLOAD_ONLY;
>  
> -	ret = dmxdev->demux->allocate_ts_feed(dmxdev->demux, &feed->ts,
> +	ret = dmxdev->demux->allocate_ts_feed(dmxdev->demux, &tsfeed,
>  					      dvb_dmxdev_ts_callback);
>  	if (ret < 0)
>  		return ret;
>  
> -	tsfeed = feed->ts;
>  	tsfeed->priv = filter;
>  
>  	ret = tsfeed->set(tsfeed, feed->pid, ts_type, ts_pes, timeout);
> @@ -661,6 +660,7 @@ static int dvb_dmxdev_start_feed(struct dmxdev *dmxdev,
>  		return ret;
>  	}
>  
> +	feed->ts = tsfeed;
>  	return 0;
>  }
>  
> @@ -924,10 +924,12 @@ static int dvb_dmxdev_remove_pid(struct dmxdev *dmxdev,
>  		return -EINVAL;
>  
>  	list_for_each_entry_safe(feed, tmp, &filter->feed.ts, next) {
> -		if ((feed->pid == pid) && (feed->ts != NULL)) {
> -			feed->ts->stop_filtering(feed->ts);
> -			filter->dev->demux->release_ts_feed(filter->dev->demux,
> -							    feed->ts);
> +		if (feed->pid == pid) {
> +			if (feed->ts) {
> +				feed->ts->stop_filtering(feed->ts);
> +				filter->dev->demux->release_ts_feed(filter->dev->demux,
> +								    feed->ts);
> +			}
>  			list_del(&feed->next);
>  			kfree(feed);
>  		}
> 
> 
> base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
#syz upstream

-- 
Krystian Kaniewski
